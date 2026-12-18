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

/// [text] as spans: the parts between `**` pairs in [boldStyle], and those
/// between `_` pairs in italics.
List<TextSpan> guideMarkup(String text, {required TextStyle boldStyle}) => [
      for (final match
          in RegExp(r'\*\*(.+?)\*\*|_(.+?)_|[^*_]+|[*_]').allMatches(text))
        if (match.group(1) != null)
          TextSpan(text: match.group(1), style: boldStyle)
        else if (match.group(2) != null)
          TextSpan(
            text: match.group(2),
            style: const TextStyle(fontStyle: FontStyle.italic),
          )
        else
          TextSpan(text: match.group(0)),
    ];
