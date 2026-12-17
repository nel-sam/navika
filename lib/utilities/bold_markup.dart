import 'package:material_ui/material_ui.dart';

/// [text] as spans, with the parts between `**` pairs in [boldStyle].
List<TextSpan> boldMarkup(String text, {required TextStyle boldStyle}) {
  final parts = text.split('**');
  return [
    for (var index = 0; index < parts.length; index++)
      if (parts[index].isNotEmpty)
        TextSpan(
          text: parts[index],
          style: index.isOdd ? boldStyle : null,
        ),
  ];
}
