import 'dart:math' as math;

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

  /// Keeps the card from taking over the menu on tablets. The picture is then
  /// narrower than the card and hangs on its right side, next to the labels.
  static const _maxHeight = 275.0;

  /// Cards wider than this are on a tablet; narrower ones show all of the
  /// picture.
  static const _tabletWidth = 480.0;

  /// The picture's own proportions, in stitches.
  static const _pictureWidth = 70.0;
  static const _pictureHeight = 56.0;

  /// The part of the height a card at [_maxHeight] shows, without some of the
  /// empty rows at the top.
  static const _croppedHeight = 48.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final scale = (w / 350.0).clamp(0.85, 1.4);
        final fullHeight = w * _pictureHeight / _pictureWidth;
        final isCapped = w > _tabletWidth;
        return Material(
          color: colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(32 * scale),
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            height: isCapped ? _maxHeight : fullHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: SizedBox(
                    width: isCapped
                        ? math.min(
                            w,
                            _maxHeight * _pictureWidth / _croppedHeight,
                          )
                        : w,
                    height: double.infinity,
                    child: SvgPicture.asset(
                      imageAssetPath,
                      fit: BoxFit.cover,
                      alignment: Alignment.bottomCenter,
                    ),
                  ),
                ),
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
