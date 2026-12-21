import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/lang_data/gender_guide_content.dart';
import 'package:navika/lang_data/words/case_words.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/personal_pronoun.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/settings/dialect_examples.dart';

import 'utilities/dart_literals.dart';

/// Text the app shows, and where it comes from.
typedef _Shown = ({String text, String source});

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

/// The whole words of [text], lowercased. Markup such as `**`, `[ ]` and `*`
/// is left out, as the app draws it as styling.
Iterable<String> _words(String text) => RegExp(r'\p{L}+', unicode: true)
    .allMatches(text.replaceAll(RegExp(r'[*\[\]]'), ''))
    .map((match) => match[0]!.toLowerCase());

/// The words of [shown] that [dialect] must not show, as failure lines.
Iterable<String> _offences(DialectType dialect, Iterable<_Shown> shown) sync* {
  final forbidden = _forbidden[dialect]!;
  for (final (:text, :source) in shown) {
    for (final word in _words(text).toSet().intersection(forbidden)) {
      if (_isAllowed(dialect, word, source)) continue;
      yield '${dialect.name}: "$word" in $source: "$text"';
    }
  }
}

/// Every form of the word behind a blank, as the answer page's table shows
/// them.
List<String> _forms(Object? word) => switch (word) {
      Noun noun => noun.getUniqueDeclensions(),
      Adjective adjective => adjective.getUniqueDeclensions(),
      PersonalPronoun pronoun => [
          pronoun.dictionary,
          ...pronoun.getUniqueDeclensions(),
        ],
      _ => const [],
    };

Iterable<_Shown> _combos(String pool, List<PANCombo> combos) sync* {
  for (final combo in combos) {
    final source = '$pool › ${CaseDrillItem(combo).studyKey}';
    for (final part in combo.sentenceParts) {
      yield (text: part.displayValue, source: source);
      for (final value in part.correctValues) {
        yield (text: value, source: source);
      }
      for (final form in _forms(part.actualObject)) {
        yield (text: form, source: '$source (forms of the blank\'s word)');
      }
    }
  }
}

/// Everything the app shows in [dialect], from its data.
Iterable<_Shown> _shownIn(DialectType dialect) sync* {
  for (final caseType in Cases.values.where((c) => c != Cases.Unspecified)) {
    for (final exerciseType
        in ExerciseTypes.values.where((t) => t.name.startsWith('case_'))) {
      yield* _combos(
        'caseDrillPool(${caseType.name}, ${exerciseType.name})',
        caseDrillPool(
          caseType: caseType,
          exerciseType: exerciseType,
          dialect: dialect,
          isPremium: true,
        ),
      );
    }
  }
  yield* _combos(
    'allWordsPool',
    allWordsPool(dialect: dialect, isPremium: true),
  );
  yield* _combos('countingDrillPool', countingDrillPool(dialect: dialect));

  for (final tense in VerbTenses.values) {
    for (final item in verbDrillPool(tense: tense, dialect: dialect)) {
      final source = 'verbDrillPool(${tense.name}) › ${item.studyKey}';
      yield (text: item.verb.infinitive, source: source);
      for (final form in item.forms) {
        yield (text: form.pronoun, source: '$source › ${form.key}');
        yield (text: form.answer, source: '$source › ${form.key}');
      }
    }
  }

  for (final item in cyrillicWordBank) {
    final latin = item.latinFor(dialect);
    final source = 'cyrillicWordBank › ${item.translationKey}';
    yield (text: latin, source: source);
    yield (text: toCyrillic(latin), source: source);
  }

  for (final caseType in DeclensionGuideContent.order) {
    final content = DeclensionGuideContent.of(caseType, dialect);
    final source = 'DeclensionGuideContent.of(${caseType.name})';
    for (final example in content.examples) {
      yield (text: example.text, source: '$source › example');
    }
    for (final cell in content.table.cells) {
      yield (text: cell.text, source: '$source › table');
    }
    for (final pronoun in content.pronouns) {
      for (final line in pronoun.lines) {
        yield (text: line.text, source: '$source › ${pronoun.pronoun.name}');
      }
    }
  }

  for (final content in GenderGuideContent.of(dialect)) {
    final source = 'GenderGuideContent.of › ${content.gender.name}';
    for (final example in [...content.examples, ...content.exceptions]) {
      yield (text: example.text, source: source);
    }
  }

  final labels = SbcLabels(dialect);
  for (final (name, text) in [
    ('cyrillic', SbcLabels.cyrillic),
    ('cases', SbcLabels.cases),
    ('verbs', SbcLabels.verbs),
    ('justTables', SbcLabels.justTables),
    ('grammarGuide', SbcLabels.grammarGuide),
    ('declensionGuide', SbcLabels.declensionGuide),
    ('nouns', SbcLabels.nouns),
    ('numbers', SbcLabels.numbers),
    ('ordinalNumbers', SbcLabels.ordinalNumbers),
    ('counting', SbcLabels.counting),
    ('allCases', SbcLabels.allCases),
    ('adjectives', labels.adjectives),
    ('exerciseType', labels.exerciseType),
    ('nounsAndAdjectives', labels.nounsAndAdjectives),
    ('practiceDaily', labels.practiceDaily),
    ('presentTense', labels.presentTense),
    ('pastTense', labels.pastTense),
    ('futureTense', labels.futureTense),
    ('personalPronouns', labels.personalPronouns),
    ('specificWords', labels.specificWords),
    ('wordOrder', labels.wordOrder),
  ]) {
    yield (text: text, source: 'SbcLabels.$name');
  }

  for (final info in CaseInfo.all) {
    yield (
      text: info.question(dialect),
      source: 'CaseInfo ${info.caseType.name} question',
    );
  }

  final practiced = <Object>{
    for (final combo in allWordsPool(dialect: dialect, isPremium: true))
      for (final part in combo.sentenceParts)
        if (part.isCorrectable && part.actualObject != null)
          part.actualObject as Object,
  };
  for (final word in CaseWord.all) {
    final dictionary = word.dictionary(dialect, practiced);
    if (dictionary != null) {
      yield (text: dictionary, source: 'CaseWord.all (specific words)');
    }
  }

  final ((start, changing, end), airplane) = DialectExamples.wordsOf(dialect);
  yield (text: '$start$changing$end', source: 'DialectExamples "beautiful"');
  yield (text: airplane, source: 'DialectExamples "airplane"');
}

/// Literals that name a key, an asset or a path rather than show text.
bool _isKey(String text) =>
    !text.contains(RegExp(r'\s')) && text.contains(RegExp(r'[_/]'));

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
      final offences = _offences(dialect, _shownIn(dialect)).toSet();
      expect(offences, isEmpty, reason: offences.join('\n'));
    });
  }

  test('no literal in lib shows a word of another dialect', () {
    final offences = <String>{};
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    for (final file in files) {
      final path = file.path.replaceAll(r'\', '/');
      final fileDialects = path.contains('/ekavian/')
          ? {DialectType.Serbia}
          : path.contains('/ijekavian/')
              ? {DialectType.Croatia, DialectType.Bosnia}
              : {...DialectType.values};
      final literals = dartLiterals(
        file.readAsStringSync(),
        fileDialects: fileDialects,
      );
      for (final (:text, :line, :dialects) in literals) {
        if (_isKey(text)) continue;
        for (final dialect in dialects) {
          offences.addAll(
            _offences(dialect, [(text: text, source: '$path:$line')]),
          );
        }
      }
    }
    expect(offences, isEmpty, reason: offences.join('\n'));
  });
}
