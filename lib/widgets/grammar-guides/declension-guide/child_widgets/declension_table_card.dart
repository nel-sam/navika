import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/gender_sheet.dart';
import 'package:navika/widgets/shared/nav_card.dart';

/// The case's endings by gender and number, then what the marked cells and
/// the asterisks mean.
class DeclensionTableCard extends StatelessWidget {
  const DeclensionTableCard({
    super.key,
    required this.table,
    required this.dialect,
  });

  final DeclensionTable table;
  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tags = table.cells.map((cell) => cell.tag).toSet();
    final sameAs = table.sameAs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NavCard(
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
          child: Column(
            children: [
              _HeaderRow(dialect: dialect),
              const SizedBox(height: 6),
              _Row(
                label: N.t('singular'),
                dots: 1,
                cells: table.cells.sublist(0, 3),
                badgeLetter: sameAs?.letter,
              ),
              Divider(height: 1, color: colorScheme.outlineVariant),
              _Row(
                label: N.t('plural'),
                dots: 3,
                cells: table.cells.sublist(3),
                badgeLetter: sameAs?.letter,
              ),
            ],
          ),
        ),
        if (tags.contains(DeclensionCellTag.same))
          _LegendRow(
            badge: const _Badge(tag: DeclensionCellTag.same, square: true),
            text: N.t('equalDeclensions'),
          ),
        if (sameAs != null && tags.contains(DeclensionCellTag.sameAsCase))
          _LegendRow(
            badge: _Badge(
              tag: DeclensionCellTag.sameAsCase,
              letter: sameAs.letter,
              square: true,
            ),
            text: N.t(sameAs.legend),
          ),
        for (final (index, note) in table.notes.indexed)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 30,
                  child: Text(
                    '*' * (index + 1),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: guideMarkup(
                        N.t(note),
                        boldStyle: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.35,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// The gender of each column. Opens the sheet on how nouns get their gender.
class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.dialect});

  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => showGenderSheet(context: context, dialect: dialect),
        borderRadius: BorderRadius.circular(14),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              SizedBox(
                width: _labelWidth,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    Icons.info_outline_rounded,
                    size: 22,
                    color: Theme.of(context).colorScheme.primary,
                    semanticLabel: N.t('genderGuideTitle'),
                  ),
                ),
              ),
              for (final (gender, color, key) in [
                (Genders.Feminine, colors.feminine, 'fem'),
                (Genders.Masculine, colors.masculine, 'masc'),
                (Genders.Neuter, colors.neuter, 'neut'),
              ])
                Expanded(
                  child: Column(
                    children: [
                      Icon(N.getGenderIcon(gender), color: color, size: 20),
                      const SizedBox(height: 2),
                      Text(
                        N.t(key).toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                          color: color,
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
  }
}

const double _labelWidth = 72;

class _Row extends StatelessWidget {
  const _Row({
    required this.label,
    required this.dots,
    required this.cells,
    required this.badgeLetter,
  });

  final String label;
  final int dots;

  /// Feminine, masculine and neuter.
  final List<DeclensionCell> cells;
  final String? badgeLetter;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = NavikaThemeColors.of(context);
    final genderColors = [colors.feminine, colors.masculine, colors.neuter];
    final labelColor = colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: _labelWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    for (var dot = 0; dot < dots; dot++)
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 3),
                        decoration: BoxDecoration(
                          color: labelColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                      color: labelColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final (index, cell) in cells.indexed)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: _Cell(
                  cell: cell,
                  endingColor: genderColors[index],
                  badgeLetter: badgeLetter,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.cell,
    required this.endingColor,
    required this.badgeLetter,
  });

  final DeclensionCell cell;
  final Color endingColor;
  final String? badgeLetter;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tag = cell.tag;
    final tagColor = _tagColor(context, tag);

    final text = Text.rich(
      TextSpan(
        children: [
          for (final (index, line) in cell.lines.indexed) ...[
            if (index > 0) const TextSpan(text: '\n'),
            // Endings sit between square brackets.
            for (final (part, piece) in line.split(RegExp(r'[\[\]]')).indexed)
              if (piece.isNotEmpty)
                TextSpan(
                  text: piece,
                  style: part.isOdd
                      ? TextStyle(
                          color: endingColor, fontWeight: FontWeight.w800)
                      : null,
                ),
          ],
        ],
      ),
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 16,
        height: 1.25,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    );

    final box = Container(
      constraints: const BoxConstraints(minHeight: 60),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      decoration: tagColor == null
          ? null
          : BoxDecoration(
              color: tagColor.withValues(alpha: 0.14),
              border: Border.all(color: tagColor, width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
      // Long words shrink instead of breaking on narrow phones.
      child: FittedBox(fit: BoxFit.scaleDown, child: text),
    );

    if (tag == DeclensionCellTag.none) return box;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        box,
        Positioned(
          top: -7,
          right: -5,
          child: _Badge(tag: tag, letter: badgeLetter),
        ),
      ],
    );
  }
}

Color? _tagColor(BuildContext context, DeclensionCellTag tag) => switch (tag) {
      DeclensionCellTag.same => NavikaThemeColors.of(context).equalItem,
      DeclensionCellTag.sameAsCase => Theme.of(context).colorScheme.primary,
      DeclensionCellTag.none => null,
    };

/// "=" on cells whose forms are the same, or the other case's letter.
class _Badge extends StatelessWidget {
  const _Badge({required this.tag, this.letter, this.square = false});

  final DeclensionCellTag tag;
  final String? letter;

  /// The legend's version: a rounded square like the cells.
  final bool square;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = _tagColor(context, tag)!;
    final isSame = tag == DeclensionCellTag.same;
    final foreground = isSame ? const Color(0xFF3D2A00) : colorScheme.onPrimary;

    return ExcludeSemantics(
      child: Container(
        width: square ? 22 : 18,
        height: square ? 22 : 18,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          shape: square ? BoxShape.rectangle : BoxShape.circle,
          borderRadius: square ? BorderRadius.circular(6) : null,
          border: square
              ? null
              : Border.all(color: colorScheme.surfaceContainerLow, width: 2),
        ),
        child: Text(
          isSame ? '=' : letter ?? '',
          style: TextStyle(
            fontSize: square ? 13 : 10,
            height: 1,
            fontWeight: FontWeight.w900,
            color: foreground,
          ),
        ),
      ),
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.badge, required this.text});

  final Widget badge;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, left: 4),
      child: Row(
        children: [
          badge,
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
