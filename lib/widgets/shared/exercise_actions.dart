import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_hint_intro.dart';
import 'package:navika/state/guidance_flags.dart';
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
  static const _iconGap = 8.0;
  static const _hintPadding = EdgeInsetsDirectional.fromSTEB(18, 0, 22, 0);
  static const _nextPadding = EdgeInsets.symmetric(horizontal: 12);
  static const _textStyle =
      TextStyle(fontSize: 17, fontWeight: FontWeight.w800);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) =>
            _buildRow(context, _labelsFit(context, constraints.maxWidth)),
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
    final colors = Theme.of(context).colorScheme;
    final hintStyle = FilledButton.styleFrom(
      backgroundColor: colors.primaryContainer,
      foregroundColor: colors.onPrimaryContainer,
      // More room after the label than before the icon, so the word doesn't
      // hug the button's edge.
      padding: showHintLabel ? _hintPadding : EdgeInsets.zero,
      textStyle: _textStyle,
    );
    const hintIcon = Icon(Icons.lightbulb_outline, size: _iconSize);
    return Row(
      children: [
        Tooltip(
          message: N.t('previous'),
          child: SizedBox(
            width: _height,
            height: _height,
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
          const SizedBox(width: _gap),
          // Sized to its label so the word is never cut; Next takes the rest.
          // On a narrow phone only the icon stays, to leave room for Next.
          Tooltip(
            message: N.t('hintTooltip'),
            child: SizedBox(
              width: showHintLabel ? null : _height,
              height: _height,
              child: showHintLabel
                  ? FilledButton.icon(
                      onPressed: _hintPressed(context),
                      icon: hintIcon,
                      label: Text(N.t('hint')),
                      style: hintStyle,
                    )
                  : FilledButton(
                      onPressed: _hintPressed(context),
                      style: hintStyle,
                      child: Semantics(label: N.t('hint'), child: hintIcon),
                    ),
            ),
          ),
        ],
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
    );
  }
}
