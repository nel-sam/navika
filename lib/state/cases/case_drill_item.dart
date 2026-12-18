import 'package:navika/lang_data/cases_exercises/mixed_exercises.dart';
import 'package:navika/lang_data/cases_exercises/number_counting_exercises.dart';
import 'package:navika/lang_data/words/numbers.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/personal_pronoun.dart';
import 'package:navika/state/content_generators/akuzativ_generators.dart';
import 'package:navika/state/content_generators/dativ_generators.dart';
import 'package:navika/state/content_generators/genitiv_generators.dart';
import 'package:navika/state/content_generators/instrumental_generators.dart';
import 'package:navika/state/content_generators/lokativ_generators.dart';
import 'package:navika/state/content_generators/nominativ_generators.dart';
import 'package:navika/state/content_generators/vokativ_generators.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:nrs_flutter_lib/cute/c_answer_attempt.dart';
import 'package:nrs_flutter_lib/cute/c_universal_text_input.dart';

/// One sentence of a case drill: its blanks, what the user typed in each and
/// how the attempt went.
class CaseDrillItem {
  CaseDrillItem(this.combo, {this.keyPrefix = 'case'})
      : blankIndexes = [
          for (var index = 0; index < combo.sentenceParts.length; index++)
            if (combo.sentenceParts[index].isCorrectable) index,
        ];

  final PANCombo combo;

  /// Starts [studyKey], so each exercise family keeps its own progress.
  final String keyPrefix;

  /// Indexes into the combo's sentence parts of the parts to fill in.
  final List<int> blankIndexes;
  final Map<int, String> _userInput = {};
  final CAnswerAttempt attempt = CAnswerAttempt();

  /// The blank being answered, an index into [blankIndexes].
  int activeBlank = 0;

  /// Identifies the sentence and its blanks for saved progress. The blanks'
  /// answers are part of it, because one sentence can be drilled with
  /// different blanks in different exercise types.
  String get studyKey => '$keyPrefix:${combo.caseType.name}:'
      '${combo.sentenceParts.map(
            (part) => part.isCorrectable
                ? '[${part.correctValues.join('|')}]'
                : part.displayValue,
          ).join(' ')}';

  CaseSentencePart part(int blank) => combo.sentenceParts[blankIndexes[blank]];

  CaseSentencePart get activePart => part(activeBlank);

  /// The word to decline in [blank]: what the sentence shows, or else the
  /// dictionary form of the word behind it.
  String dictionary(int blank) {
    final part = this.part(blank);
    if (part.displayValue.isNotEmpty) return part.displayValue;
    return switch (part.actualObject) {
      Noun noun => noun.dictionary,
      Adjective adjective => adjective.dictionary,
      PersonalPronoun pronoun => pronoun.dictionary,
      _ => '',
    };
  }

  /// How many things a counting sentence counts; null in other sentences.
  int? get count {
    for (var blank = 0; blank < blankIndexes.length; blank++) {
      final object = part(blank).actualObject;
      if (object is Adjective) {
        final value = CardinalNumbersBank.values[object.dictionary];
        if (value != null) return value;
      }
    }
    return null;
  }

  /// The key of the singular or plural tag. Null after 2, 3 and 4: several
  /// things, but their noun is in the genitive singular, so neither fits.
  String? get numberTagKey {
    if (!combo.isPlural) return 'singular';
    final count = this.count;
    return count != null && CardinalNumbersBank.takesSingularNoun(count)
        ? null
        : 'plural';
  }

  /// The key of the rule behind a counting sentence without its own note.
  String get countingRuleKey {
    final count = this.count ?? 1;
    if (!CardinalNumbersBank.takesSingularNoun(count)) {
      return 'extrainfo_nouns_for_numbers_5_and_above_decline_in_genitive_plural';
    }
    return count % 10 == 1
        ? 'extrainfo_both_number_and_noun_decline_when_counting_a_single_thing'
        : 'extrainfo_nouns_for_numbers_2_to_4';
  }

  /// The first noun to decline, e.g. the one a counting sentence counts.
  Noun? get noun {
    for (var blank = 0; blank < blankIndexes.length; blank++) {
      final object = part(blank).actualObject;
      if (object is Noun) return object;
    }
    return null;
  }

  String input(int blank) => _userInput[blank] ?? '';

  void setInput(int blank, String value) => _userInput[blank] = value;

  void clearInput() => _userInput.clear();

  /// Accepted answers for [blank], in either script. [cyrillicFirst] puts
  /// the Cyrillic ones first, so a hint fills in Cyrillic.
  List<String> correctValues(int blank, {bool cyrillicFirst = false}) =>
      withCyrillic(part(blank).correctValues, cyrillicFirst: cyrillicFirst);

  bool isSolved(int blank) =>
      universalTextInputStatus(
        value: input(blank),
        correctValues: correctValues(blank),
      ) ==
      CUniversalTextInputStatus.correct;

  bool get isComplete =>
      blankIndexes.isNotEmpty &&
      [for (var blank = 0; blank < blankIndexes.length; blank++) blank]
          .every(isSolved);

  /// The first unsolved blank after [blank], wrapping around; null when all
  /// are solved.
  int? nextUnsolved(int blank) {
    for (var offset = 1; offset <= blankIndexes.length; offset++) {
      final candidate = (blank + offset) % blankIndexes.length;
      if (!isSolved(candidate)) return candidate;
    }
    return null;
  }

  CAnswerField answerField(int blank) => (
        key: 'blank-$blank',
        value: input(blank),
        correctValues: correctValues(blank),
      );

  List<CAnswerField> get answerFields => [
        for (var blank = 0; blank < blankIndexes.length; blank++)
          answerField(blank),
      ];
}

/// Every sentence of one menu row: [caseType] drilled as [exerciseType].
/// [Cases.All] mixes sentences of every case.
List<PANCombo> caseDrillPool({
  required Cases caseType,
  required ExerciseTypes exerciseType,
  required DialectType dialect,
  required bool isPremium,
}) {
  final List<PANCombo> combos = switch (caseType) {
    Cases.All => MixedExercises(dialect).all,
    Cases.Nom =>
      NominativGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Gen =>
      GenitivGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Dat =>
      DativGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Aku =>
      AkuzativGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Vok =>
      VokativGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Lok =>
      LokativGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Ins =>
      InstrumentalGenerators.createExercise(exerciseType, dialect, isPremium)
          .map((state) => state.combos)
          .toList(),
    Cases.Unspecified => const <PANCombo>[],
  };
  return combos
      .where((combo) => combo.sentenceParts.any((part) => part.isCorrectable))
      .toList();
}

/// Every counting sentence: numbers with the nouns they count.
List<PANCombo> countingDrillPool({required DialectType dialect}) {
  final exercises = NumberCountingExercises(dialect: dialect);
  return [...exercises.ages, ...exercises.countingThings]
      .where((combo) => combo.sentenceParts.any((part) => part.isCorrectable))
      .toList();
}

/// The study keys of [countingDrillPool], for mastery counts on the menu.
List<String> countingDrillPoolKeys({required DialectType dialect}) =>
    countingDrillPool(dialect: dialect)
        .map((combo) => CaseDrillItem(combo, keyPrefix: 'count').studyKey)
        .toList();

/// The study keys of [caseDrillPool], for mastery counts on the menus.
List<String> caseDrillPoolKeys({
  required Cases caseType,
  required ExerciseTypes exerciseType,
  required DialectType dialect,
  required bool isPremium,
}) =>
    caseDrillPool(
      caseType: caseType,
      exerciseType: exerciseType,
      dialect: dialect,
      isPremium: isPremium,
    ).map((combo) => CaseDrillItem(combo).studyKey).toList();
