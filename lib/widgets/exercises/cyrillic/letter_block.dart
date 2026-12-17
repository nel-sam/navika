import 'package:material_ui/material_ui.dart';

/// A square Cyrillic-chart tile: the Latin letter small on top, and the
/// Cyrillic letter, capital and small, below it.
class LetterBlock extends StatelessWidget {
  const LetterBlock({
    super.key,
    required this.latin,
    required this.cyrillic,
    required this.tileColor,
    required this.latinColor,
    required this.cyrillicColor,
  });

  /// Small letters; the capitals are made from them.
  final String latin;
  final String cyrillic;
  final Color tileColor;
  final Color latinColor;
  final Color cyrillicColor;

  /// Capitalizes only the first letter, so lj becomes Lj, not LJ.
  static String _capital(String letters) => letters.isEmpty
      ? letters
      : letters[0].toUpperCase() + letters.substring(1);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      label: '$latin, $cyrillic',
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: tileColor,
              boxShadow: [
                BoxShadow(
                  // A darker shade of the tile.
                  color: Color.alphaBlend(
                    colorScheme.shadow.withValues(alpha: 0.35),
                    tileColor,
                  ),
                  offset: const Offset(0, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            padding: const EdgeInsets.all(6),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${_capital(latin)} $latin',
                      style: TextStyle(
                        color: latinColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${_capital(cyrillic)} $cyrillic',
                      style: TextStyle(
                        color: cyrillicColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
