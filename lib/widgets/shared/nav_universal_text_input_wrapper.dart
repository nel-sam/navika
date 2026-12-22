import 'package:navika/nav_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

/// The exercise answer input: [NUniversalTextInput] in the navika theme,
/// wired to [attempt] so every exercise records hints and wrong answers the
/// same way.
class NavUniversalTextInputWrapper extends StatelessWidget {
  const NavUniversalTextInputWrapper({
    super.key,
    required this.attempt,
    this.inputKey,
    required this.fieldKey,
    required this.value,
    required this.correctValues,
    required this.onChanged,
    this.onFocused,
    this.onHintUsed,
    this.onCorrect,
    this.showHintString = false,
    this.showMaxLength = false,
    this.showProgressDots = true,
    this.autofocus = false,
    this.scrollPadding = const EdgeInsets.all(20),
    this.placeholder,
    this.dotsBelow = false,
    this.trailing,
    this.borderColor,
    this.beckon = false,
    this.showTip = true,
  });

  /// [scrollPadding] for an input with the exercise's button row right under
  /// it: focusing it brings the buttons above the keyboard too.
  static const revealActionsBelow = EdgeInsets.fromLTRB(20, 20, 20, 96);

  final NAnswerAttempt attempt;

  /// Gives the exercise's Hint button access to the input's `giveHint`.
  final GlobalKey<NUniversalTextInputState>? inputKey;

  /// Identifies this field within [attempt].
  final String fieldKey;
  final String value;
  final List<String> correctValues;
  final ValueChanged<String> onChanged;
  final VoidCallback? onFocused;

  /// Called after the hint is recorded on [attempt], to rebuild or save.
  final VoidCallback? onHintUsed;
  final VoidCallback? onCorrect;
  final bool showHintString;
  final bool showMaxLength;
  final bool showProgressDots;
  final bool autofocus;
  final EdgeInsets scrollPadding;

  /// Shown while the field is empty.
  final String? placeholder;

  /// Puts the progress dots under the text, for a narrow field.
  final bool dotsBelow;

  /// Shown at the end of the field, in place of the completion badge.
  final Widget? trailing;

  /// Border while the field is empty; the primary color when null.
  final Color? borderColor;

  /// Marks the field to answer next: it glows and says "Tap to type" until
  /// the learner focuses it.
  final bool beckon;

  /// Lets this field show the tip on where to type while it is the field to
  /// answer, on a session's first question. Off where the tip doesn't fit.
  final bool showTip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final navikaColors = theme.extension<NavikaThemeColors>();
    return NUniversalTextInput(
      key: inputKey,
      value: value,
      correctValues: correctValues,
      onChanged: onChanged,
      onHintUsed: () {
        attempt.useHint(fieldKey);
        onHintUsed?.call();
      },
      onCorrect: onCorrect,
      onFocused: onFocused,
      onFocusLost: (text) => attempt.leaveField(
        (key: fieldKey, value: text, correctValues: correctValues),
      ),
      showHintString: showHintString,
      showMaxLength: showMaxLength,
      showProgressDots: showProgressDots,
      usedHint: attempt.isHinted(fieldKey),
      readOnly: attempt.completionHandled,
      autofocus: autofocus,
      scrollPadding: scrollPadding,
      placeholder: placeholder,
      dotsBelow: dotsBelow,
      trailing: trailing,
      borderColor: borderColor,
      beckon: beckon,
      beckonPlaceholder: N.t('tapToType'),
      tip: showTip ? N.t('answerTip') : null,
      correctColor: colorScheme.tertiary,
      hintedCorrectColor: navikaColors?.hintedCorrect ?? colorScheme.secondary,
      onCorrectColor: colorScheme.onTertiary,
    );
  }
}
