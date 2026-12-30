import 'package:material_ui/material_ui.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/choice_grid.dart';
import 'package:navika/widgets/shared/choice_pill.dart';

/// The options of a [ChooseFormat]: whole forms two by two, or endings in a
/// row.
class ChooseAnswer extends StatelessWidget {
  const ChooseAnswer({
    super.key,
    required this.format,
    required this.script,
    required this.speech,
    required this.onPicked,
  });

  final ChooseFormat format;
  final String Function(String text) script;
  final Locale speech;
  final ValueChanged<ChoiceOption> onPicked;

  /// Longer options than this get a row of their own.
  static const _longestHalfWidth = 18;

  @override
  Widget build(BuildContext context) {
    final isEnding = format.stem != null;
    return LayoutBuilder(
      builder: (context, constraints) {
        final int columns;
        if (isEnding) {
          // Two rows on a narrow phone, to keep the pills easy to tap.
          columns = constraints.maxWidth >= 5 * 46 + 4 * 8 ? 5 : 3;
        } else {
          columns = format.options
                  .any((option) => option.label.length > _longestHalfWidth)
              ? 1
              : 2;
        }
        return ChoiceGrid(
          columns: columns,
          children: [
            for (final option in format.options) _buildOption(option, isEnding),
          ],
        );
      },
    );
  }

  Widget _buildOption(ChoiceOption option, bool isEnding) {
    final picked = format.picked;
    final isRemoved = format.removed.contains(option);
    final isEmpty = option.label.isEmpty;
    return ChoicePill(
      label: isEnding && !isEmpty
          ? '–${script(option.label)}'
          : script(option.label),
      semanticLabel: isEmpty ? N.t('noChange') : null,
      speech: speech,
      state: picked == null
          ? isRemoved
              ? ChoiceState.dimmed
              : ChoiceState.idle
          : option.isCorrect
              ? ChoiceState.correct
              : option == picked
                  ? ChoiceState.wrong
                  : ChoiceState.dimmed,
      onTap: picked != null || isRemoved ? null : () => onPicked(option),
    );
  }
}
