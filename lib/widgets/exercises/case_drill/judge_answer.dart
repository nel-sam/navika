import 'package:material_ui/material_ui.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/choice_grid.dart';
import 'package:navika/widgets/shared/choice_pill.dart';

/// The Correct and Not correct buttons of a [JudgeFormat].
class JudgeAnswer extends StatelessWidget {
  const JudgeAnswer({super.key, required this.format, required this.onPicked});

  final JudgeFormat format;

  /// Called with true for Correct.
  final ValueChanged<bool> onPicked;

  @override
  Widget build(BuildContext context) => ChoiceGrid(
        columns: 2,
        children: [
          _buildButton(true, N.t('judgeCorrect'), Icons.check),
          _buildButton(false, N.t('judgeNotCorrect'), Icons.close),
        ],
      );

  Widget _buildButton(bool saysCorrect, String label, IconData icon) =>
      ChoicePill(
        label: label,
        icon: icon,
        height: 56,
        radius: 20,
        fontSize: 18,
        state: !format.isAnswered
            ? ChoiceState.idle
            : format.saidCorrect != saysCorrect
                ? ChoiceState.dimmed
                : format.gotItRight
                    ? ChoiceState.correct
                    : ChoiceState.wrong,
        onTap: format.isAnswered ? null : () => onPicked(saysCorrect),
      );
}
