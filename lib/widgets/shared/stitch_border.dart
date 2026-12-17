import 'package:material_ui/material_ui.dart';

/// A cross-stitch band of triangles along the top or bottom edge of a hero
/// card: a full row of stitches on the edge, with triangles pointing inward.
class StitchBorder extends StatelessWidget {
  const StitchBorder({
    super.key,
    required this.color,
    this.pointsDown = true,
    this.stitch = 7,
  });

  final Color color;

  /// True for the top band, whose triangles hang down.
  final bool pointsDown;

  /// The size of one stitch, gap included.
  final double stitch;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: stitch * _StitchBorderPainter.rows,
        width: double.infinity,
        child: CustomPaint(
          painter: _StitchBorderPainter(
            color: color,
            pointsDown: pointsDown,
            stitch: stitch,
          ),
        ),
      ),
    );
  }
}

class _StitchBorderPainter extends CustomPainter {
  _StitchBorderPainter({
    required this.color,
    required this.pointsDown,
    required this.stitch,
  });

  /// Stitches per triangle row, from the edge inward.
  static const _rowWidths = [11, 9, 5, 3, 1];
  static const rows = 5;
  static const _period = 12;

  final Color color;
  final bool pointsDown;
  final double stitch;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    // An odd number, with a triangle in the middle one, mirrors both halves.
    final fitting = (size.width / stitch).floor();
    final columns = fitting.isOdd ? fitting : fitting - 1;
    final center = columns ~/ 2;
    // Center the pattern, so both ends of the band match.
    final offsetX = (size.width - columns * stitch) / 2;
    final gap = stitch * 0.18;

    for (var row = 0; row < rows; row++) {
      final y = pointsDown ? row * stitch : (rows - 1 - row) * stitch;
      for (var column = 0; column < columns; column++) {
        final filled = row == 0 ||
            ((column - center + _period ~/ 2) % _period - _period ~/ 2).abs() <=
                _rowWidths[row] ~/ 2;
        if (!filled) continue;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              offsetX + column * stitch + gap / 2,
              y + gap / 2,
              stitch - gap,
              stitch - gap,
            ),
            Radius.circular(stitch * 0.15),
          ),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_StitchBorderPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.pointsDown != pointsDown ||
      oldDelegate.stitch != stitch;
}
