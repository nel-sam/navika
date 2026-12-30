import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';

enum ChoiceState { idle, correct, wrong, dimmed }

/// One answer option: a rounded button that turns green or red, with a badge
/// on its corner, once it is picked.
class ChoicePill extends StatelessWidget {
  const ChoicePill({
    super.key,
    required this.label,
    required this.state,
    required this.onTap,
    this.semanticLabel,
    this.speech,
    this.icon,
    this.height = 46,
    this.radius = 16,
    this.fontSize = 19,
  });

  final String label;
  final ChoiceState state;

  /// Null when the option can't be picked any more.
  final VoidCallback? onTap;

  /// What a screen reader says instead of [label].
  final String? semanticLabel;

  /// The language of [label]; null for the UI's.
  final Locale? speech;
  final IconData? icon;
  final double height;
  final double radius;
  final double fontSize;

  static const _badgeSize = 20.0;

  @override
  Widget build(BuildContext context) {
    final answerColors = NavikaAnswerColors.of(context);
    final colors = switch (state) {
      ChoiceState.idle => answerColors.idle,
      ChoiceState.correct => answerColors.correct,
      ChoiceState.wrong => answerColors.wrong,
      ChoiceState.dimmed => answerColors.dimmed,
    };
    final isMarked = state == ChoiceState.correct || state == ChoiceState.wrong;
    final icon = this.icon;

    return Semantics(
      container: true,
      button: true,
      enabled: onTap != null,
      attributedLabel: spokenLabel(
        semanticLabel ?? label,
        semanticLabel == null ? speech : null,
      ),
      value: switch (state) {
        ChoiceState.correct => N.t('badgeCorrect'),
        ChoiceState.wrong => N.t('badgeWrong'),
        _ => null,
      },
      onTap: onTap,
      excludeSemantics: true,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: colors.fill,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
              side: BorderSide(color: colors.border, width: isMarked ? 2 : 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Container(
                constraints: BoxConstraints(minHeight: height),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                alignment: Alignment.center,
                // Shrinks rather than cuts a long form.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: fontSize + 3, color: colors.text),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        label,
                        maxLines: 1,
                        locale: speech,
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                          color: colors.text,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (isMarked)
            Positioned(
              top: -6,
              right: -7,
              child: Container(
                width: _badgeSize,
                height: _badgeSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: state == ChoiceState.correct
                      ? answerColors.correctBadge
                      : answerColors.wrongBadge,
                ),
                child: Icon(
                  state == ChoiceState.correct ? Icons.check : Icons.close,
                  size: 14,
                  color: answerColors.onBadge,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
