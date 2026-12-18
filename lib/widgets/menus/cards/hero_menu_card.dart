import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/menu_arrow_circle.dart';

/// The big picture card at the top of the main menu: [imageAssetPath] is an
/// SVG with its own dark background and room at the top for the labels.
class HeroMenuCard extends StatelessWidget {
  const HeroMenuCard({
    super.key,
    required this.transLabel,
    required this.label,
    required this.imageAssetPath,
    required this.onTap,
  });

  /// English name, shown large.
  final String transLabel;

  /// Serbo-Croatian name, under [transLabel].
  final String label;
  final String imageAssetPath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final scale = (w / 350.0).clamp(0.85, 1.4);
        return Material(
          color: colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(32 * scale),
          clipBehavior: Clip.antiAlias,
          child: AspectRatio(
            // The picture's own proportions.
            aspectRatio: 70 / 56,
            child: Stack(
              fit: StackFit.expand,
              children: [
                SvgPicture.asset(imageAssetPath, fit: BoxFit.cover),
                Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    onTap: onTap,
                    child: Padding(
                      padding: EdgeInsets.all(22 * scale),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  transLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 30 * scale,
                                    height: 1.1,
                                    color: colorScheme.onInverseSurface,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.8,
                                  ),
                                ),
                                Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 16 * scale,
                                    color: colorScheme.inversePrimary,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          MenuArrowCircle(
                            size: 44 * scale,
                            backgroundColor: colorScheme.surfaceContainerLowest,
                            iconColor: colorScheme.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
