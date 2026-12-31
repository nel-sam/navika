import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/lang_data/coach/coach_question_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_session_progress.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';
import 'package:nrs_flutter_lib/coach/n_coach.dart';
import 'package:nrs_flutter_lib/coach/n_coach_service.dart';

/// A short level check in [dialect], then the coach's written feedback.
class Coach extends StatelessWidget {
  const Coach({
    super.key,
    required this.dialect,
    this.questions,
    this.service,
  });

  final DialectType dialect;

  /// Tests pass their own; the question bank when not given.
  final List<NChoiceQuestion>? questions;

  /// The real API when not given.
  final NCoachService? service;

  /// The API's code of the language of [dialect].
  static String targetLanguage(DialectType dialect) => switch (dialect) {
        DialectType.Serbia => 'SR',
        DialectType.Croatia => 'HR',
        DialectType.Bosnia => 'BS',
      };

  @override
  Widget build(BuildContext context) {
    return NCoach(
      app: APP_NAME,
      targetLanguage: targetLanguage(dialect),
      service: service,
      loadQuestions: () async =>
          questions ??
          [for (final question in coachQuestionBank) question.of(dialect)],
      t: N.t,
      header: NavPageHeader(title: N.t('coach')),
      progressBuilder: (index, total) => NavSessionProgress(
        currentIndex: index,
        total: total,
        color: Theme.of(context).colorScheme.primary,
      ),
      actionsBuilder: ({required onPrevious, required onNext}) =>
          ExerciseActions(
        showHint: false,
        onPrevious: onPrevious,
        onNext: onNext,
        nextLabel: N.t('next'),
      ),
    );
  }
}
