import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class InstrumentalDeclensionTable extends StatelessWidget {
  const InstrumentalDeclensionTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    final secondEqualColor = colors.secondEqualItem;

    return DeclensionTable(
      showEqualItemNote: true,
      additionalEqualItemColor: secondEqualColor,
      notes: [N.t('instrumentalFemSing'), N.t('softLettersOgEg')],
      borderedItemNote: N.t('sameAsLok'),
      masculineSingular: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Brz'),
          N.declensionExampleTextSpan('im\n', color: colors.masculine),
          N.declensionExampleTextSpan('ps'),
          N.declensionExampleTextSpan('om', color: colors.masculine),
          N.declensionExampleTextSpan('**'),
        ],
      ),
      masculinePlural: DeclensionTableCell(
        isEqualItem: true,
        equalItemColor: secondEqualColor,
        children: [
          N.declensionExampleTextSpan('Lijep'),
          N.declensionExampleTextSpan('im\n', color: colors.masculine),
          N.declensionExampleTextSpan('jezic'),
          N.declensionExampleTextSpan('ima', color: colors.masculine),
        ],
        highlightItem: true,
      ),
      feminineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('om\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('om', color: colors.feminine),
        N.declensionExampleTextSpan('*'),
      ]),
      femininePlural: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Moj'),
          N.declensionExampleTextSpan('im\n', color: colors.feminine),
          N.declensionExampleTextSpan('kuć'),
          N.declensionExampleTextSpan('ama', color: colors.feminine),
        ],
        highlightItem: true,
      ),
      neuterSingular: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Vruć'),
          N.declensionExampleTextSpan('im\n', color: colors.neuter),
          N.declensionExampleTextSpan('vin'),
          N.declensionExampleTextSpan('om', color: colors.neuter),
          N.declensionExampleTextSpan('**'),
        ],
      ),
      neuterPlural: DeclensionTableCell(
        isEqualItem: true,
        equalItemColor: secondEqualColor,
        children: [
          N.declensionExampleTextSpan('Vruć'),
          N.declensionExampleTextSpan('im \n', color: colors.neuter),
          N.declensionExampleTextSpan('vin'),
          N.declensionExampleTextSpan('ima', color: colors.neuter),
        ],
        highlightItem: true,
      ),
    );
  }
}
