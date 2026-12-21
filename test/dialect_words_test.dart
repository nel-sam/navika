import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/cyrillic_script.dart';

import 'utilities/dart_literals.dart';
import 'utilities/dialect_text.dart';

final Map<String, dynamic> _wordList =
    jsonDecode(File('test/dialect_words.json').readAsStringSync())
        as Map<String, dynamic>;

/// The words each dialect must never show, in Latin and Cyrillic, from
/// dialect_words.json.
final Map<DialectType, Set<String>> _forbidden = {
  for (final MapEntry(:key, :value)
      in (_wordList['forbidden'] as Map<String, dynamic>).entries)
    DialectType.values.byName(key): {
      for (final word in (value as List).cast<String>()) ...[
        word.toLowerCase(),
        toCyrillic(word).toLowerCase(),
      ],
    },
};

/// Words a dialect may show after all in one source, such as Croatian
/// "sto" meaning 100: its dialect, the word and the start of its source.
final List<({DialectType dialect, String word, String source})> _allowed = [
  for (final entry in (_wordList['allowed'] as List).cast<Map>())
    (
      dialect: DialectType.values.byName(entry['dialect'] as String),
      word: (entry['word'] as String).toLowerCase(),
      source: entry['source'] as String,
    ),
];

bool _isAllowed(DialectType dialect, String word, String source) =>
    _allowed.any((allowed) =>
        allowed.dialect == dialect &&
        (allowed.word == word || toCyrillic(allowed.word) == word) &&
        source.startsWith(allowed.source));

/// The words of [shown] that [dialect] must not show, as failure lines.
Iterable<String> _offences(DialectType dialect, Iterable<Shown> shown) sync* {
  final forbidden = _forbidden[dialect]!;
  for (final (:text, :source) in shown) {
    for (final word in words(text).toSet().intersection(forbidden)) {
      if (_isAllowed(dialect, word, source)) continue;
      yield '${dialect.name}: "$word" in $source: "$text"';
    }
  }
}

/// The dialects of each literal of [source], by its text.
Map<String, Set<DialectType>> _literalDialects(String source) => {
      for (final literal in dartLiterals(source))
        literal.text: literal.dialects,
    };

const _serbia = {DialectType.Serbia};
const _croatia = {DialectType.Croatia};
const _bosnia = {DialectType.Bosnia};
const _notSerbia = {DialectType.Croatia, DialectType.Bosnia};
const _notCroatia = {DialectType.Serbia, DialectType.Bosnia};
const _every = {...DialectType.values};

void main() {
  group('dartLiterals finds the dialect branch of', () {
    test('a ternary, nested or in an interpolation', () {
      expect(
        _literalDialects('''
final a = isSerbian ? 'sr' : 'hr';
final b = dialect == DialectType.Croatia ? 'hr2' : 'sr2';
final c = croatian ? 'hr3' : serbian ? 'sr3' : 'bs3';
final d = 'start \${serbian ? 'sr4' : 'hr4'} end';
final e = isPremium ? 'any' : 'any2';
final f = f(x: !isSerbian ? 'hr5' : 'sr5', y: 'any3');
String? g = 'any4';
'''),
        {
          'sr': _serbia,
          'hr': _notSerbia,
          'hr2': _croatia,
          'sr2': _notCroatia,
          'hr3': _croatia,
          'sr3': _serbia,
          'bs3': _bosnia,
          'sr4': _serbia,
          'hr4': _notSerbia,
          'start   end': _every,
          'any': _every,
          'any2': _every,
          'hr5': _notSerbia,
          'sr5': _serbia,
          'any3': _every,
          'any4': _every,
        },
      );
    });

    test('an if, an early return, a switch arm and a named argument', () {
      expect(
        _literalDialects('''
String get a {
  if (dialect == DialectType.Serbia) return 'sr';
  return 'hr';
}
String b() {
  if (isCroatian) {
    return 'hr2';
  } else {
    return 'sr2';
  }
}
final c = switch (dialect) {
  DialectType.Serbia => ('sr3', 'sr4'),
  DialectType.Croatia || DialectType.Bosnia => 'hr3',
};
final d = [if (isSerbian) 'sr5', 'any'];
final e = Item(serbian: 'sr6', croatian: 'hr6', bosnian: 'bs6');
// 'comment'
'''),
        {
          'sr': _serbia,
          'hr': _notSerbia,
          'hr2': _croatia,
          'sr2': _notCroatia,
          'sr3': _serbia,
          'sr4': _serbia,
          'hr3': _notSerbia,
          'sr5': _serbia,
          'any': _every,
          'sr6': _serbia,
          'hr6': _croatia,
          'bs6': _bosnia,
        },
      );
    });
  });

  test('dialect_words.json lists words for every dialect', () {
    expect(_forbidden.keys, unorderedEquals(DialectType.values));
  });

  for (final dialect in DialectType.values) {
    test('$dialect shows no word of another dialect', () {
      final offences = _offences(dialect, shownIn(dialect)).toSet();
      expect(offences, isEmpty, reason: offences.join('\n'));
    });
  }

  test('no literal in lib shows a word of another dialect', () {
    final offences = <String>{};
    for (final (:text, :source, :dialects) in libLiterals()) {
      for (final dialect in dialects) {
        offences.addAll(_offences(dialect, [(text: text, source: source)]));
      }
    }
    expect(offences, isEmpty, reason: offences.join('\n'));
  });
}
