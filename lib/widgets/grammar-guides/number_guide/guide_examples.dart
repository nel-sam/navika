import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// An example in the language, its ending between `**`, and the key of its
/// translation.
typedef GuideExample = ({String text, String translation});

/// Examples one under another, each with its translation at the end.
class GuideExamples extends StatelessWidget {
  const GuideExamples({super.key, required this.examples});

  final List<GuideExample> examples;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ending = NavikaThemeColors.of(context).ending;
    return Column(
      children: [
        for (final example in examples)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                // Either side wraps when both don't fit on one line.
                Expanded(
                  flex: 3,
                  child: Text.rich(
                    TextSpan(
                      children: boldMarkup(
                        example.text,
                        boldStyle: TextStyle(color: ending),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: Text(
                    N.t('guideEx_${example.translation}'),
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 15,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
