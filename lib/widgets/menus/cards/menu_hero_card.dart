import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/bold_markup.dart';

/// The dark card at the top of a menu: a textile [header], then a title and
/// a sentence about the exercises below.
class MenuHeroCard extends StatelessWidget {
  const MenuHeroCard({
    super.key,
    required this.header,
    required this.headerAspectRatio,
    required this.title,
    required this.summary,
  });

  final Widget header;
  final double headerAspectRatio;
  final String title;

  /// May hold **bold** words.
  final String summary;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onInverseSurface;

    return Material(
      color: colorScheme.inverseSurface,
      borderRadius: BorderRadius.circular(32),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(aspectRatio: headerAspectRatio, child: header),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    children: boldMarkup(
                      summary,
                      boldStyle: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.35,
                    color: textColor.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
