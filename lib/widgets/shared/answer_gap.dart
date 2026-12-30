import 'package:material_ui/material_ui.dart';

/// The line in a sentence where the answer goes, on the baseline of its text.
WidgetSpan answerGap({required Color color, required double width}) =>
    WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Container(
        width: width,
        height: 3,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
