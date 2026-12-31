import 'package:material_ui/material_ui.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';

typedef ProgressChange = ({ItemProgress before, ItemProgress after});

/// Saves one result per question, as every drill does: when the question
/// is completed, or when the user moves past it with Next. Going back or
/// leaving the drill saves nothing.
mixin StudyResultRecorder<W extends StatefulWidget> on State<W> {
  StudyStore get studyStore;
  StudyMix get studyMix;

  /// Saves [attempt]'s result for [key], and the one of each tested ability,
  /// unless one was saved already.
  /// Null when saving failed; the user was told.
  Future<ProgressChange?> saveResult(
    String key,
    NAnswerAttempt attempt,
    Map<String, StudyResult> abilities,
  ) async {
    final before = studyStore.progressOf(key);
    if (attempt.resultRecorded) return (before: before, after: before);
    attempt.resultRecorded = true;
    try {
      final after = await studyStore.recordResult(
        key,
        attempt.result,
        abilities: abilities,
        mix: studyMix,
      );
      return (before: before, after: after);
    } on Exception {
      attempt.resultRecorded = false;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(N.t('progressSaveError'))),
        );
      }
      return null;
    }
  }
}

/// The reward sheet's line on how mastery changed.
String masteryLine(NAttemptOutcome outcome, ProgressChange change) {
  const mastery = StudyStore.masteryThreshold;
  final count = change.after.perfectCount;
  final dropped = change.before.status == StudyStatus.mastered &&
      change.after.status != StudyStatus.mastered;
  return switch (outcome) {
    _ when dropped => N.t('masteryDropped', inserts: ['$count', '$mastery']),
    NAttemptOutcome.hinted =>
      N.t('hintUsedMastery', inserts: ['$count', '$mastery']),
    NAttemptOutcome.corrected =>
      N.t('correctedMastery', inserts: ['$count', '$mastery']),
    NAttemptOutcome.perfect => count >= mastery
        ? N.t('masteredMessage')
        : N.t('masteryUp', inserts: ['$count', '$mastery']),
  };
}
