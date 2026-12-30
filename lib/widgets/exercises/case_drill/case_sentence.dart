import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/utilities/ending_span.dart';
import 'package:navika/widgets/shared/answer_gap.dart';

/// The sentence of a case drill: its words, with each blank as a gap, a form
/// to check or its answer, depending on the item's format.
class CaseSentence extends StatelessWidget {
  const CaseSentence({
    super.key,
    required this.item,
    required this.script,
    required this.speech,
    required this.fontSize,
    required this.gapWidth,
  });

  final CaseDrillItem item;

  /// Writes the sentence's words in the script on screen, read as [speech].
  final String Function(String text) script;
  final Locale speech;
  final double fontSize;
  final double gapWidth;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final format = item.format;
    final spans = <InlineSpan>[];
    for (final (index, part) in item.combo.sentenceParts.indexed) {
      final blank = item.blankIndexes.indexOf(index);
      final List<InlineSpan> shown;
      if (blank < 0) {
        // Words filled in by the exercise type come padded with spaces.
        shown = [TextSpan(text: script(part.displayValue.trim()))];
      } else {
        shown = switch (format) {
          TypeFormat() => [_typed(context, blank)],
          ChooseFormat() => _chosen(context, format, blank),
          JudgeFormat() => _judged(context, format, blank),
        };
      }
      if (shown.isEmpty) continue;
      if (spans.isNotEmpty) spans.add(const TextSpan(text: ' '));
      spans.addAll(shown);
    }
    return Text.rich(
      TextSpan(children: spans),
      locale: speech,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: fontSize,
        height: 1.4,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: colorScheme.onSurface,
      ),
    );
  }

  InlineSpan _typed(BuildContext context, int blank) {
    if (item.isSolved(blank)) return _right(context, blank, item.input(blank));
    return answerGap(
      color: blank == item.activeBlank
          ? NavikaAnswerColors.of(context).gap
          : Theme.of(context).colorScheme.outline,
      width: gapWidth,
    );
  }

  List<InlineSpan> _chosen(
    BuildContext context,
    ChooseFormat format,
    int blank,
  ) {
    final picked = format.picked;
    final stem = format.stem;
    if (stem != null) {
      if (blank != format.endingBlank) {
        return [
          TextSpan(text: script(item.part(blank).correctValues.first)),
        ];
      }
      return [
        if (picked == null || picked.isCorrect)
          _stemWithEnding(context, stem, picked?.label)
        else ...[
          _struck(context, picked.forms[blank]),
          const TextSpan(text: ' '),
          _right(context, blank, format.correct.forms[blank]),
        ],
      ];
    }
    if (picked != null) {
      return [_right(context, blank, format.correct.forms[blank])];
    }
    // One gap for all the words of an option.
    return [
      if (blank == 0)
        answerGap(
          color: NavikaAnswerColors.of(context).gap,
          width: gapWidth,
        ),
    ];
  }

  List<InlineSpan> _judged(
    BuildContext context,
    JudgeFormat format,
    int blank,
  ) {
    final right = item.part(blank).correctValues.first;
    final wrong = format.wrongForms[blank]?.form;
    if (!format.isAnswered) {
      return [
        TextSpan(
          text: script(wrong ?? right),
          style: TextStyle(
            fontWeight: FontWeight.w800,
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.dotted,
            decorationThickness: 2,
            decorationColor: NavikaAnswerColors.of(context).gap,
          ),
        ),
      ];
    }
    return [
      if (wrong != null) ...[
        _struck(context, wrong),
        const TextSpan(text: ' '),
        _right(context, blank, right),
      ] else
        TextSpan(
          text: script(right),
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: NavikaAnswerColors.of(context).correct.text,
          ),
        ),
    ];
  }

  InlineSpan _struck(BuildContext context, String form) {
    final color = NavikaAnswerColors.of(context).wrong.text;
    return TextSpan(
      text: script(form),
      style: TextStyle(
        fontWeight: FontWeight.w700,
        color: color,
        decoration: TextDecoration.lineThrough,
        decorationThickness: 2,
        decorationColor: color,
      ),
    );
  }

  /// The right [form] in green, with its ending in raspberry.
  InlineSpan _right(BuildContext context, int blank, String form) => endingSpan(
        stem: script(item.dictionary(blank)),
        form: script(form),
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: NavikaAnswerColors.of(context).correct.text,
        ),
        endingColor: NavikaThemeColors.of(context).ending,
      );

  /// The stem and the place for its ending, which a line break must not
  /// separate.
  InlineSpan _stemWithEnding(
    BuildContext context,
    String stem,
    String? ending,
  ) {
    final colors = NavikaAnswerColors.of(context);
    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: script(stem),
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            if (ending == null)
              answerGap(color: colors.gap, width: 40)
            else if (ending.isNotEmpty)
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: Container(
                  margin: const EdgeInsets.only(left: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: colors.picked.fill,
                    border: Border.all(color: colors.picked.border, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    script(ending),
                    style: TextStyle(
                      fontSize: fontSize,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                      color: colors.picked.text,
                    ),
                  ),
                ),
              ),
          ],
        ),
        maxLines: 1,
        style: TextStyle(
          fontSize: fontSize,
          height: 1.4,
          letterSpacing: -0.3,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
