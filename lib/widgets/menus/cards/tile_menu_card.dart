import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// A square-ish menu tile: a cross-stitch picture in the top right and the
/// labels in the bottom left.
class TileMenuCard extends StatelessWidget {
  const TileMenuCard({
    super.key,
    required this.transLabel,
    required this.label,
    required this.backgroundColor,
    required this.titleColor,
    required this.labelColor,
    required this.onTap,
    this.imageAssetPath,
    this.image,
    this.imageHeightFactor = 0.5,
    this.topLabel,
    this.topLabelColor,
    this.imageAtStart = false,
    this.isLocked = false,
  });

  /// The large name.
  final String transLabel;

  /// Under [transLabel], e.g. the Serbo-Croatian name or the case questions.
  final String label;
  final Color backgroundColor;
  final Color titleColor;
  final Color labelColor;
  final VoidCallback onTap;

  /// An SVG in the top right corner, or [image] for anything else.
  final String? imageAssetPath;
  final Widget? image;

  /// The picture's height as a share of the tile's width; on a tile much
  /// wider than it's high, of its height instead.
  final double imageHeightFactor;

  /// A small line in the top left, e.g. what a case is for.
  final String? topLabel;
  final Color? topLabelColor;
  final bool isLocked;

  /// Puts the picture in the top left instead of the top right.
  final bool imageAtStart;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        // A tile much wider than it's high, on a tablet, sizes its contents by
        // its height, so the picture stays clear of the labels.
        final w = maxWidth > maxHeight * 1.3 ? maxHeight * 1.1 : maxWidth;
        final scale = (w / 165.0).clamp(0.8, 1.5);
        final pad = 16.0 * scale;
        final picture = image ??
            (imageAssetPath == null
                ? null
                : SvgPicture.asset(
                    imageAssetPath!,
                    height: w * imageHeightFactor,
                    excludeFromSemantics: true,
                  ));

        return Material(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(32 * scale),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(pad),
              child: Stack(
                children: [
                  if (picture != null)
                    Positioned(
                      top: 0,
                      left: imageAtStart ? 0 : null,
                      right: imageAtStart ? null : 0,
                      child: picture,
                    ),
                  if (topLabel != null)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: w * 0.34,
                      child: Text(
                        topLabel!,
                        style: TextStyle(
                          fontSize: 13 * scale,
                          height: 1.3,
                          color: topLabelColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  if (isLocked)
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Icon(Icons.lock, color: labelColor, size: 20),
                    ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            transLabel,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 22 * scale,
                              height: 1.15,
                              color: titleColor,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            label,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 15 * scale,
                              color: labelColor,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
