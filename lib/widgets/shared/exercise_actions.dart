import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// The button row of every exercise: Previous, Hint and Next.
/// A null callback disables its button; [showHint] removes Hint entirely, for
/// pages without hints.
class ExerciseActions extends StatelessWidget {
  const ExerciseActions({
    super.key,
    required this.onPrevious,
    this.onHint,
    this.showHint = true,
    required this.onNext,
    required this.nextLabel,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onHint;
  final bool showHint;
  final VoidCallback? onNext;
  final String nextLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const height = 56.0;
    const textStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.w800);
    return Row(
      children: [
        Tooltip(
          message: N.t('previous'),
          child: SizedBox(
            width: height,
            height: height,
            child: OutlinedButton(
              onPressed: onPrevious,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.outline, width: 1.5),
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.skip_previous_outlined),
            ),
          ),
        ),
        if (showHint) ...[
          const SizedBox(width: 10),
          // Sized to its label so the word is never cut; Next takes the rest.
          Tooltip(
            message: N.t('hintTooltip'),
            child: SizedBox(
              height: height,
              child: FilledButton.icon(
                onPressed: onHint,
                icon: const Icon(Icons.lightbulb_outline, size: 22),
                label: Text(N.t('hint')),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  // More room after the label than before the icon, so the
                  // word doesn't hug the button's edge.
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 0, 22, 0),
                  textStyle: textStyle,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: height,
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                textStyle: textStyle,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      nextLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 22),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
