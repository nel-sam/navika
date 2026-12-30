import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cyrillic/cyrillic_drill_item.dart';
import 'package:navika/utilities/speech_locales.dart';

/// The Latin sentence on the hero card: letters already written are dimmed and
/// the next one is highlighted. All white when the sentence is done.
class CyrillicHeroSentence extends StatelessWidget {
  const CyrillicHeroSentence({super.key, required this.item});

  final CyrillicDrillItem item;

  @override
  Widget build(BuildContext context) {
    final colors = NavikaAnswerColors.of(context);
    final style = TextStyle(
      fontSize: 30,
      height: 1.3,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      color: Theme.of(context).colorScheme.onInverseSurface,
    );

    // Word by word, so a line never breaks at the highlighted letter.
    final words = <List<Widget>>[[]];
    for (final (index, letter) in item.letters.indexed) {
      if (letter.latin == ' ') {
        words.add([]);
        continue;
      }
      if (index == item.position) {
        words.last.add(
          Container(
            key: const ValueKey('next-letter'),
            padding: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: colors.heroNext,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              letter.latin,
              style: style.copyWith(color: colors.onHeroNext),
            ),
          ),
        );
      } else {
        final isDimmed = !item.isDone && index < item.position;
        words.last.add(
          Text(
            letter.latin,
            style: isDimmed ? style.copyWith(color: colors.heroWritten) : style,
          ),
        );
      }
    }

    return Semantics(
      attributedLabel: spokenLabel(item.latin, latinSpeech),
      excludeSemantics: true,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        children: [
          for (final word in words)
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(mainAxisSize: MainAxisSize.min, children: word),
            ),
        ],
      ),
    );
  }
}
