import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_hint_intro.dart';
import 'package:navika/state/guidance_flags.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// The button row of every exercise: Previous, Hint and Next.
/// A null callback disables its button; [showHint] removes Hint entirely, for
/// pages without hints.
///
/// With a [chart] button, that takes the middle of the row: Hint is a smaller
/// word without its icon and Next becomes a round button like Previous.
class ExerciseActions extends StatelessWidget {
  const ExerciseActions({
    super.key,
    required this.onPrevious,
    this.onHint,
    this.showHint = true,
    required this.onNext,
    required this.nextLabel,
    this.chart,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onHint;
  final bool showHint;
  final VoidCallback? onNext;
  final String nextLabel;

  /// Opens a reference chart; null when there is none to show.
  final Widget? chart;

  /// [onHint], except that the first tap ever explains hints and their cost
  /// first, so a curious tap can back out without using one.
  VoidCallback? _hintPressed(BuildContext context) {
    final onHint = this.onHint;
    if (onHint == null) return null;
    return () async {
      if (!GuidanceFlags.hintIntroSeen) {
        unawaited(GuidanceFlags.markHintIntroSeen());
        final useHint = await showNHintIntro(
          context,
          title: N.t('hintIntroTitle'),
          message: N.t('hintIntroMessage'),
          cancelLabel: N.t('hintIntroCancel'),
          confirmLabel: N.t('hintIntroConfirm'),
        );
        if (!useHint) return;
      }
      onHint();
    };
  }

  static const _height = 56.0;
  static const _gap = 10.0;
  static const _iconSize = 22.0;
  static const _hintMaxWidth = 76.0;
  static const _iconGap = 8.0;
  static const _hintPadding = EdgeInsetsDirectional.fromSTEB(18, 0, 22, 0);
  static const _nextPadding = EdgeInsets.symmetric(horizontal: 12);
  static const _textStyle =
      TextStyle(fontSize: 17, fontWeight: FontWeight.w800);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) => _buildRow(
          context,
          chart == null && _labelsFit(context, constraints.maxWidth),
        ),
      );

  /// Whether Hint and Next can both show their whole label in [width].
  bool _labelsFit(BuildContext context, double width) {
    double buttonWidth(String label, EdgeInsetsGeometry padding) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: _textStyle),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      final textWidth = painter.width;
      painter.dispose();
      return textWidth + _iconGap + _iconSize + padding.horizontal;
    }

    return _height +
            _gap +
            buttonWidth(N.t('hint'), _hintPadding) +
            _gap +
            buttonWidth(nextLabel, _nextPadding) <=
        width;
  }

  Widget _buildRow(BuildContext context, bool showHintLabel) {
    final chart = this.chart;
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        _buildRoundButton(
          context,
          label: N.t('previous'),
          icon: Icons.skip_previous_outlined,
          onPressed: onPrevious,
        ),
        if (showHint) ...[
          const SizedBox(width: _gap),
          // Sized to its label so the word is never cut; Next takes the rest.
          // Beside a chart or on a narrow phone it is a smaller word without
          // the icon.
          Tooltip(
            message: N.t('hintTooltip'),
            child: showHintLabel
                ? SizedBox(
                    height: _height,
                    child: FilledButton.icon(
                      onPressed: _hintPressed(context),
                      icon:
                          const Icon(Icons.lightbulb_outline, size: _iconSize),
                      label: Text(N.t('hint')),
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.primaryContainer,
                        foregroundColor: colors.onPrimaryContainer,
                        // More room after the label than before the icon, so
                        // the word doesn't hug the button's edge.
                        padding: _hintPadding,
                        textStyle: _textStyle,
                      ),
                    ),
                  )
                : _buildHintText(context),
          ),
        ],
        if (chart != null) ...[
          const SizedBox(width: _gap),
          Expanded(child: chart),
          const SizedBox(width: _gap),
          _buildRoundButton(
            context,
            label: nextLabel,
            icon: Icons.skip_next_outlined,
            onPressed: onNext,
          ),
        ] else ...[
          const SizedBox(width: _gap),
          Expanded(
            child: SizedBox(
              height: _height,
              child: FilledButton(
                onPressed: onNext,
                style: FilledButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  padding: _nextPadding,
                  textStyle: _textStyle,
                ),
                // Shrinks rather than cuts a label too long for a narrow phone.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(nextLabel, maxLines: 1),
                      const SizedBox(width: _iconGap),
                      const Icon(Icons.arrow_forward, size: _iconSize),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Only the word, small enough to leave the chart button room; it shrinks
  /// when large text would make it wider than [_hintMaxWidth].
  Widget _buildHintText(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _hintMaxWidth),
      child: SizedBox(
        height: _height,
        child: FilledButton(
          onPressed: _hintPressed(context),
          style: FilledButton.styleFrom(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            textStyle: (theme.textTheme.labelLarge ?? const TextStyle())
                .copyWith(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(N.t('hint'), maxLines: 1),
          ),
        ),
      ),
    );
  }

  Widget _buildRoundButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Tooltip(
      message: label,
      child: SizedBox.square(
        dimension: _height,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.primary,
            side: BorderSide(color: colors.outline, width: 1.5),
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
          ),
          child: Icon(icon),
        ),
      ),
    );
  }
}
