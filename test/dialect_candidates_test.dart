import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:navika/models/enums.dart';

import 'utilities/dialect_text.dart';

/// Finds words that may belong to another dialect but are not yet in
/// dialect_words.json, and prints them as a report. It never fails.
///
/// A Serbian word with "ije" or "je" is a candidate when its ekavian twin,
/// that part replaced by "e", appears anywhere in the content. A Croatian or
/// Bosnian word with "e" is a candidate when its ijekavian twin, that "e"
/// replaced by "ije" or "je", appears anywhere in the content. Only Latin
/// words are checked, as the Cyrillic text is made from them.

final Map<String, dynamic> _wordList =
    jsonDecode(File('test/dialect_words.json').readAsStringSync())
        as Map<String, dynamic>;

/// Words already in dialect_words.json, for each dialect.
final Map<DialectType, Set<String>> _listed = {
  for (final MapEntry(:key, :value)
      in (_wordList['forbidden'] as Map<String, dynamic>).entries)
    DialectType.values.byName(key): {
      for (final word in (value as List).cast<String>()) word.toLowerCase(),
    },
};

/// Words that look like candidates but are not, from dialect_allowlist.json.
final Set<String> _allowlist = {
  for (final word in ((jsonDecode(
              File('test/dialect_allowlist.json').readAsStringSync())
          as Map<String, dynamic>)['words'] as List)
      .cast<String>())
    word.toLowerCase(),
};

final _latin = RegExp(r'^[a-zčćđšž]+$');

/// Each word of [dialect]'s text, with the sources it comes from.
Map<String, Set<String>> _wordSources(DialectType dialect) {
  final sources = <String, Set<String>>{};
  void add(String text, String source) {
    for (final word in words(text)) {
      if (_latin.hasMatch(word)) (sources[word] ??= {}).add(source);
    }
  }

  for (final (:text, :source) in shownIn(dialect)) {
    add(text, source);
  }
  for (final (:text, :source, :dialects) in libLiterals()) {
    if (dialects.contains(dialect)) add(text, source);
  }
  return sources;
}

/// Each word made by replacing one match of [from] in [word] with [to], with
/// its stem: the part of [word] before the match, then "e". The ekavian
/// spelling makes ijekavian forms such as "dvije" and "dvjema" share a stem.
Iterable<({String twin, String stem})> _replaceEach(
  String word,
  RegExp from,
  String to,
) =>
    from.allMatches(word).map(
          (match) => (
            twin: word.replaceRange(match.start, match.end, to),
            stem: '${word.substring(0, match.start)}e',
          ),
        );

/// The ekavian twins of an ijekavian-looking [word].
List<({String twin, String stem})> _ekavianTwins(String word) => [
      ..._replaceEach(word, RegExp('ije'), 'e'),
      ..._replaceEach(word, RegExp('(?<!i)je'), 'e'),
    ];

/// The ijekavian twins of an ekavian-looking [word].
List<({String twin, String stem})> _ijekavianTwins(String word) => [
      ..._replaceEach(word, RegExp('(?<![ij])e'), 'ije'),
      ..._replaceEach(word, RegExp('(?<![ij])e'), 'je'),
    ];

const _formsTag = " (forms of the blank's word)";

/// Sources in the order to read them: lib files first, as they name the line
/// to fix, then sentences, then the forms of a sentence's word.
int _sourceRank(String source) => source.startsWith('lib/')
    ? 0
    : source.endsWith(_formsTag)
        ? 2
        : 1;

/// The forms of one word that may belong to another dialect.
class _Group {
  _Group(this.dialects);

  final List<DialectType> dialects;
  final words = <String>{};
  final twins = <String>{};
  final sources = <String>{};
}

const _howTo = '''
Each group below is a word the named dialects show, while the other dialect's
form of it ("twin") is also somewhere in the app. Decide for each group:

  Wrong dialect   Fix the text at "Where", then add the words to
                  test/dialect_words.json under forbidden.<dialect>, so
                  dialect_words_test keeps them out.
  Correct as is   Add the words to test/dialect_allowlist.json.

"(forms of the blank's word)" means the word is not in the sentence itself but
in the table of forms of the sentence's answer word: fix that word's forms.
''';

void main() {
  test('report words that may belong to another dialect', () {
    final byDialect = {
      for (final dialect in DialectType.values)
        dialect: _wordSources(dialect),
    };
    final content = {for (final sources in byDialect.values) ...sources.keys};

    // A word with the same twins in several dialects is one entry.
    final found = <String,
        ({Set<DialectType> dialects, List<String> twins, String stem})>{};
    for (final MapEntry(key: dialect, value: sources) in byDialect.entries) {
      final twinsOf =
          dialect == DialectType.Serbia ? _ekavianTwins : _ijekavianTwins;
      for (final word in sources.keys) {
        if (_listed[dialect]!.contains(word) || _allowlist.contains(word)) {
          continue;
        }
        final twins =
            twinsOf(word).where((t) => content.contains(t.twin)).toList();
        if (twins.isEmpty) continue;
        final names = twins.map((t) => t.twin).toSet().toList()..sort();
        final entry = found['$word ${names.join(' ')}'] ??=
            (dialects: {}, twins: names, stem: twins.first.stem);
        entry.dialects.add(dialect);
      }
    }

    // Words with the same stem and dialects are forms of one word.
    final groups = <String, _Group>{};
    for (final MapEntry(key: id, value: entry) in found.entries) {
      final word = id.split(' ').first;
      final dialects =
          DialectType.values.where(entry.dialects.contains).toList();
      final group = groups['${dialects.join()} ${entry.stem}'] ??=
          _Group(dialects);
      group.words.add(word);
      group.twins.addAll(entry.twins);
      for (final dialect in dialects) {
        group.sources.addAll(byDialect[dialect]![word]!);
      }
    }

    String first(_Group group) => (group.words.toList()..sort()).first;
    final sorted = groups.values.toList()
      ..sort((a, b) {
        final byDialect = a.dialects.first.index - b.dialects.first.index;
        return byDialect != 0 ? byDialect : first(a).compareTo(first(b));
      });

    final report = StringBuffer()
      ..writeln('Dialect candidates: ${sorted.length} groups')
      ..writeln()
      ..write(_howTo);
    for (final group in sorted) {
      final sources = group.sources.toList()
        ..sort((a, b) {
          final byRank = _sourceRank(a) - _sourceRank(b);
          return byRank != 0 ? byRank : a.compareTo(b);
        });
      report
        ..writeln()
        ..writeln('${group.dialects.map((d) => d.name).join(', ')} show: '
            '${(group.words.toList()..sort()).join(', ')}')
        ..writeln('  twin: ${(group.twins.toList()..sort()).join(', ')}')
        ..writeln('  Where:');
      for (final source in sources.take(4)) {
        report.writeln('    $source');
      }
      if (sources.length > 4) {
        report.writeln('    (+${sources.length - 4} more)');
      }
    }

    // Lists ready to paste into dialect_words.json, for wrong-dialect groups.
    // if (sorted.isNotEmpty) {
    //   report
    //     ..writeln()
    //     ..writeln('Words to forbid, if all are wrong dialect:');
    //   for (final dialect in DialectType.values) {
    //     final words = {
    //       for (final group in sorted)
    //         if (group.dialects.contains(dialect)) ...group.words,
    //     }.toList()
    //       ..sort();
    //     if (words.isEmpty) continue;
    //     report.writeln(
    //         '  ${dialect.name}: ${words.map((w) => '"$w"').join(', ')}');
    //   }
    // }

    // ignore: avoid_print
    if (sorted.isNotEmpty) {
      print(report);
    }

    expect(sorted.length, 0);
  });
}
