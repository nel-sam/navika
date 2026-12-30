import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';
import 'package:navika/widgets/shared/answer_gap.dart';

/// The Cyrillic written so far, with a line where the next letter goes. Green
/// when the sentence is done.
class CyrillicWrittenBox extends StatelessWidget {
  const CyrillicWrittenBox({
    super.key,
    required this.text,
    required this.isDone,
  });

  final String text;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    final colors = NavikaAnswerColors.of(context);
    final state = isDone ? colors.correct : colors.idle;
    return Semantics(
      container: true,
      label: N.t('cyrillicSoFar'),
      attributedValue: spokenLabel(text, cyrillicSpeech),
      excludeSemantics: true,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isDone ? state.fill : colors.answerBox,
          border: Border.all(color: state.border, width: isDone ? 2 : 1.5),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: text),
              if (!isDone) answerGap(color: colors.gap, width: 22),
            ],
          ),
          key: const ValueKey('cyrillic-written'),
          locale: cyrillicSpeech,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            height: 1.3,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
            color: state.text,
          ),
        ),
      ),
    );
  }
}
