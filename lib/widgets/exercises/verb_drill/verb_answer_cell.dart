import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';

/// One form in the conjugation grid: the pronoun, then what was typed, or
/// "?" before anything is. Tap to answer it.
class VerbAnswerCell extends StatelessWidget {
  const VerbAnswerCell({
    super.key,
    required this.pronoun,
    required this.answer,
    required this.isSolved,
    required this.isHinted,
    required this.isSelected,
    required this.onTap,
  });

  final String pronoun;

  /// What the user typed so far.
  final String answer;
  final bool isSolved;
  final bool isHinted;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final navikaColors = NavikaThemeColors.of(context);
    final solvedColor =
        isHinted ? navikaColors.hintedCorrect : colorScheme.tertiary;
    final borderColor = isSolved
        ? solvedColor
        : isSelected
            ? (isHinted ? navikaColors.hintedCorrect : colorScheme.primary)
            : colorScheme.outlineVariant;
    final background = isSolved
        ? (isHinted
            ? colorScheme.secondaryContainer
            : colorScheme.tertiaryContainer)
        : colorScheme.surfaceContainerLow;
    final answerColor = isSolved
        ? solvedColor
        : isSelected && answer.isNotEmpty
            ? (isHinted ? navikaColors.hintedCorrect : colorScheme.onSurface)
            : colorScheme.onSurfaceVariant;

    final isLongPronoun = pronoun.contains(' ');
    final pronounText = Text(
      pronoun,
      maxLines: 1,
      style: TextStyle(
        fontSize: isLongPronoun ? 13 : 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: colorScheme.onSurfaceVariant,
      ),
    );
    final answerText = Text(
      answer.isEmpty ? '?' : answer,
      maxLines: 1,
      style: TextStyle(
        fontSize: isLongPronoun ? 18 : 20,
        height: 1.2,
        fontWeight: FontWeight.w800,
        letterSpacing: 0,
        color: answerColor,
      ),
    );
    Widget shrinking(Widget text) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: text,
        );

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$pronoun ${answer.isEmpty ? '?' : answer}',
      excludeSemantics: true,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: background,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: borderColor,
                width: isSelected || isSolved ? 2 : 1.5,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  // "ja sam (m)" leaves no room beside it, so the answer goes
                  // under it; a bare pronoun keeps its answer on the line.
                  child: isLongPronoun
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(child: shrinking(pronounText)),
                            Flexible(flex: 2, child: shrinking(answerText)),
                          ],
                        )
                      : Row(
                          children: [
                            pronounText,
                            const SizedBox(width: 12),
                            Expanded(child: shrinking(answerText)),
                          ],
                        ),
                ),
              ),
            ),
          ),
          if (isSolved)
            Positioned(
              top: -8,
              right: -6,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: solvedColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.check,
                  size: 15,
                  color: isHinted
                      ? navikaColors.onHintedCorrect
                      : colorScheme.onTertiary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
