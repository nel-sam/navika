import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// How two words change between the varieties: "beautiful", with the letters
/// that change in color, and "airplane".
class DialectExamples extends StatelessWidget {
  const DialectExamples({
    super.key,
    required this.dialect,
    this.wordSize = 20,
    this.meaningSize = 14,
  });

  /// The varieties in the order the app lists them.
  static const order = [
    DialectType.Serbia,
    DialectType.Croatia,
    DialectType.Bosnia,
  ];

  final DialectType dialect;
  final double wordSize;
  final double meaningSize;

  /// "beautiful", split around the letters that change, and "airplane".
  static ((String, String, String), String) wordsOf(DialectType dialect) =>
      switch (dialect) {
        DialectType.Serbia => (('l', 'e', 'po'), 'avion'),
        DialectType.Croatia => (('l', 'ije', 'po'), 'zrakoplov'),
        DialectType.Bosnia => (('l', 'ije', 'po'), 'avion'),
      };

  @override
  Widget build(BuildContext context) {
    final ((start, changing, end), airplane) = wordsOf(dialect);
    return Row(
      spacing: 8,
      children: [
        _example(
          context,
          TextSpan(
            children: [
              TextSpan(text: start),
              TextSpan(
                text: changing,
                style: TextStyle(color: NavikaThemeColors.of(context).ending),
              ),
              TextSpan(text: end),
            ],
          ),
          N.t('beautiful'),
        ),
        _example(context, TextSpan(text: airplane), N.t('airplane')),
      ],
    );
  }

  Widget _example(BuildContext context, TextSpan word, String meaning) {
    final colorScheme = Theme.of(context).colorScheme;
    return Expanded(
      // Shrinks on a narrow phone instead of wrapping.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              word,
              style: TextStyle(
                fontSize: wordSize,
                height: 1.25,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                color: colorScheme.onSurface,
              ),
            ),
            Text(
              meaning,
              style: TextStyle(
                fontSize: meaningSize,
                height: 1.3,
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
