import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';

/// Shows the shared reward sheet with the navika title and correct-answer
/// colors. [usedHint] switches to the hinted-correct palette. [answers] stay
/// visible on the sheet, which covers the exercise's inputs.
Future<bool?> showNavExerciseRewardSheet({
  required BuildContext context,
  required String message,
  required String actionLabel,
  required bool usedHint,
  required DialectType dialect,
  List<NRewardAnswer> answers = const [],
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final navikaColors = NavikaThemeColors.of(context);

  return showExerciseRewardSheet(
    context: context,
    title: dialect == DialectType.Croatia ? "Točno" : "Tačno",
    message: message,
    actionLabel: actionLabel,
    answers: answers,
    backgroundColor: usedHint
        ? colorScheme.secondaryContainer
        : colorScheme.tertiaryContainer,
    foregroundColor: usedHint
        ? colorScheme.onSecondaryContainer
        : colorScheme.onTertiaryContainer,
    badgeColor: usedHint ? navikaColors.hintedCorrect : colorScheme.tertiary,
    checkColor:
        usedHint ? navikaColors.onHintedCorrect : colorScheme.onTertiary,
  );
}
