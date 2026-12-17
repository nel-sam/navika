import 'package:material_ui/material_ui.dart';

/// A number in the number guide: the digits small on top, and the word below
/// with its [suffix], if any, in its own color.
class NumberTile extends StatelessWidget {
  const NumberTile({
    super.key,
    required this.digits,
    required this.stem,
    this.suffix = '',
    required this.tileColor,
    required this.ledgeColor,
    required this.textColor,
    required this.digitColor,
    Color? suffixColor,
  }) : suffixColor = suffixColor ?? textColor;

  final String digits;

  /// The word up to its suffix, e.g. "dva" of dvanaest.
  final String stem;
  final String suffix;
  final Color tileColor;
  final Color ledgeColor;
  final Color textColor;
  final Color digitColor;
  final Color suffixColor;

  static const ledgeHeight = 4.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$digits, $stem$suffix',
      child: ExcludeSemantics(
        child: Container(
          margin: const EdgeInsets.only(bottom: ledgeHeight),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            color: tileColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: ledgeColor,
                offset: const Offset(0, ledgeHeight),
              ),
            ],
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    digits,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: digitColor,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: stem),
                        TextSpan(
                          text: suffix,
                          style: TextStyle(color: suffixColor),
                        ),
                      ],
                    ),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.3,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
