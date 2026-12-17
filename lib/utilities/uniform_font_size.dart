import 'package:material_ui/material_ui.dart';

/// The largest size up to [style]'s own at which every one of [texts] fits
/// [maxWidth] on one line. Keeps the cells of a table one size, where scaling
/// each long word on its own would not.
double uniformFontSize(
  BuildContext context, {
  required Iterable<String> texts,
  required double maxWidth,
  required TextStyle style,
}) {
  final fullStyle = DefaultTextStyle.of(context).style.merge(style);
  var widest = 0.0;
  for (final text in texts) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: fullStyle),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    if (painter.width > widest) widest = painter.width;
    painter.dispose();
  }
  final size = fullStyle.fontSize!;
  // Half a pixel of slack, so rounding never wraps the last letter.
  return widest <= maxWidth ? size : size * (maxWidth - 0.5) / widest;
}
