import 'dart:math';

import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';

/// One sentence of a preposition drill, its options and how the attempt went.
class PrepositionDrillItem {
  PrepositionDrillItem({
    required this.level,
    required this.preposition,
    required this.sentenceIndex,
    required this.dialect,
    Random? random,
  }) : options = [...level.prepositions]..shuffle(random);

  final PrepositionLevel level;

  /// The one that goes in the gap.
  final Preposition preposition;
  final int sentenceIndex;
  final DialectType dialect;
  final List<Preposition> options;
  final NAnswerAttempt attempt = NAnswerAttempt();
  Preposition? picked;

  /// Wrong options that hints took away.
  final Set<Preposition> removed = {};

  String get studyKey => prepositionStudyKey(level, preposition, sentenceIndex);

  String get _sentence => preposition.sentences[sentenceIndex].of(dialect);
  String get before => _sentence.split('_').first;
  String get after => _sentence.split('_').last;
  String get answer => preposition.text.of(dialect);
  String get fullSentence => '$before$answer$after';
  String get translation => N.t(preposition.translationKey(sentenceIndex));

  bool get isAnswered => picked != null;
  bool get isCorrect => picked == preposition;

  NAnswerField get answerField => (
        key: 'preposition',
        value: picked?.text.of(dialect) ?? '',
        correctValues: [answer],
      );

  Map<String, StudyResult> get abilityResults =>
      {preposition.ability.id: attempt.result};

  List<Preposition> get removable => [
        for (final option in options)
          if (option != preposition && !removed.contains(option)) option,
      ];
}

/// Identifies a sentence for saved progress.
///
/// Careful: [sentenceIndex] is the sentence's place in the preposition's list.
/// Add new sentences at the end: reordering or removing one gives its progress
/// to another sentence.
String prepositionStudyKey(
  PrepositionLevel level,
  Preposition preposition,
  int sentenceIndex,
) =>
    'preposition:${level.id}:${preposition.key}:$sentenceIndex';

/// Every sentence of [level].
List<PrepositionDrillItem> prepositionDrillPool({
  required PrepositionLevel level,
  required DialectType dialect,
  Random? random,
}) =>
    [
      for (final preposition in level.prepositions)
        for (var index = 0; index < preposition.sentences.length; index++)
          PrepositionDrillItem(
            level: level,
            preposition: preposition,
            sentenceIndex: index,
            dialect: dialect,
            random: random,
          ),
    ]..shuffle(random);

/// The study keys of [level]'s sentences, for its mastery count.
List<String> prepositionLevelKeys(PrepositionLevel level) => [
      for (final preposition in level.prepositions)
        for (var index = 0; index < preposition.sentences.length; index++)
          prepositionStudyKey(level, preposition, index),
    ];
