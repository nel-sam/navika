import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/constants.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/explanation_icon_cell.dart';
import 'package:navika/widgets/shared/count_table_cells.dart';
import 'package:nrs_flutter_lib/constants.dart';

class DeclensionTable extends StatelessWidget {
  final DeclensionTableCell masculineSingular;
  final DeclensionTableCell masculinePlural;

  final DeclensionTableCell feminineSingular;
  final DeclensionTableCell femininePlural;

  final DeclensionTableCell neuterSingular;
  final DeclensionTableCell neuterPlural;

  final String borderedItemNote;
  final bool showEqualItemNote;

  /// Border color of cells that match a second case. Null when there is none.
  final Color? additionalEqualItemColor;
  final List<String>? notes;

  const DeclensionTable({
    Key? key,
    required this.masculineSingular,
    required this.feminineSingular,
    required this.neuterSingular,
    required this.masculinePlural,
    required this.femininePlural,
    required this.neuterPlural,
    this.notes,
    this.borderedItemNote = '',
    this.showEqualItemNote = false,
    this.additionalEqualItemColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = NavikaThemeColors.of(context);
    final additionalEqualItemColor = this.additionalEqualItemColor;

    return Column(
      children: [
        Padding(
          padding:
              const EdgeInsets.only(top: FONT_SIZE * 2, bottom: FONT_SIZE * 2),
          child: Table(
            border: TableBorder.all(
              color: colorScheme.outline,
              borderRadius: BorderRadius.circular(FONT_SIZE),
            ),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(children: [
                // Headers
                TableCellWrapper(
                  isHeader: true,
                  child: Container(),
                ),
                ExplanationIconCell(
                  isHeader: true,
                  icon: Icon(N.getGenderIcon(Genders.Feminine),
                      color: colors.feminine),
                  label: N.t('fem'),
                ),
                ExplanationIconCell(
                  isHeader: true,
                  icon: Icon(N.getGenderIcon(Genders.Masculine),
                      color: colors.masculine),
                  label: N.t('masc'),
                ),
                ExplanationIconCell(
                  isHeader: true,
                  icon: Icon(N.getGenderIcon(Genders.Neuter),
                      color: colors.neuter),
                  label: N.t('neut'),
                ),
              ]),
              TableRow(children: [
                SingularTableCell(),
                TableCellWrapper(child: feminineSingular),
                TableCellWrapper(child: masculineSingular),
                TableCellWrapper(child: neuterSingular),
              ]),
              TableRow(children: [
                PluralTableCell(),
                TableCellWrapper(child: femininePlural),
                TableCellWrapper(child: masculinePlural),
                TableCellWrapper(child: neuterPlural),
              ])
            ],
          ),
        ),
        if (notes != null)
          ...notes!.map(
            (note) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8, right: 6),
                    child: Text(
                      getAsterisk(notes!.indexOf(note) + 1),
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  ),
                  Flexible(
                    child: RichText(
                      maxLines: 10,
                      text: TextSpan(
                        style: TextStyle(
                            fontSize: 12, color: colorScheme.onSurfaceVariant),
                        children: [
                          TextSpan(text: note, style: DECLINED_LETTER_STYLE)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (showEqualItemNote)
          Row(
            children: [
              Padding(
                // Little square
                padding: const EdgeInsets.only(right: 5),
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    border: Border.all(color: colors.equalItem),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              if (additionalEqualItemColor != null)
                Padding(
                  // Little square 1
                  padding: const EdgeInsets.only(right: 5),
                  child: Container(
                    width: 13,
                    height: 13,
                    decoration: BoxDecoration(
                      border: Border.all(color: additionalEqualItemColor),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 12, // TODO: Verify text color
                  ),
                  children: [
                    TextSpan(
                      text: N.t('equalDeclensions'),
                      style: DECLINED_LETTER_STYLE,
                    )
                  ],
                ),
              ),
            ],
          ),
        borderedItemNote != ''
            ? Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Padding(
                      // Little square 1
                      padding: const EdgeInsets.only(right: 5),
                      child: Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Theme.of(context).colorScheme.primary),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 12, // TODO: Verify text color
                        ),
                        children: [
                          TextSpan(
                              text: borderedItemNote,
                              style: DECLINED_LETTER_STYLE)
                        ],
                      ),
                    ),
                  ],
                ),
              )
            : Container(),
      ],
    );
  }

  String getAsterisk(int count) {
    var result = '';

    for (int i = 0; i < count; i++) {
      result += '*';
    }

    return result;
  }
}

class TableCellWrapper extends StatelessWidget {
  final Widget child;
  final bool isHeader;

  const TableCellWrapper({
    Key? key,
    required this.child,
    this.isHeader = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TableCell(
      child: Container(height: this.isHeader ? 60 : 75, child: child),
      verticalAlignment: TableCellVerticalAlignment.middle,
    );
  }
}
