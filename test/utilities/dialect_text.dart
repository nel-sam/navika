import 'dart:io';

import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/lang_data/gender_guide_content.dart';
import 'package:navika/lang_data/preposition_bank.dart';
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

import 'dart_literals.dart';

/// Text the app shows, and where it comes from.
typedef Shown = ({String text, String source});

/// The whole words of [text], lowercased. Markup such as `**`, `[ ]` and `*`
/// is left out, as the app draws it as styling.
Iterable<String> words(String text) => RegExp(r'\p{L}+', unicode: true)
    .allMatches(text.replaceAll(RegExp(r'[*\[\]]'), ''))
    .map((match) => match[0]!.toLowerCase());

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

Iterable<Shown> _combos(String pool, List<PANCombo> combos) sync* {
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
Iterable<Shown> shownIn(DialectType dialect) sync* {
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

  for (final level in prepositionLevels) {
    for (final preposition in level.prepositions) {
      final source = 'prepositionLevels › ${level.id} › ${preposition.key}';
      yield (text: preposition.text.of(dialect), source: source);
      for (final sentence in preposition.sentences) {
        yield (text: sentence.of(dialect), source: source);
      }
    }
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
    ('prepositions', labels.prepositions),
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
bool isKey(String text) =>
    !text.contains(RegExp(r'\s')) && text.contains(RegExp(r'[_/]'));

/// Every literal of the Dart files in lib that shows text, with the dialects
/// that can show it. Files under `/ekavian/` are Serbian only, files under
/// `/ijekavian/` Croatian and Bosnian only.
Iterable<({String text, String source, Set<DialectType> dialects})>
    libLiterals() sync* {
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
      if (isKey(text)) continue;
      yield (text: text, source: '$path:$line', dialects: dialects);
    }
  }
}
