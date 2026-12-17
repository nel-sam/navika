import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class GenitivDeclensionTable extends StatelessWidget {
  const GenitivDeclensionTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    return DeclensionTable(
      notes: [N.t('softLettersOgEg')],
      showEqualItemNote: true,
      borderedItemNote: N.t('sameAsAkuz'),
      masculineSingular: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Brz'),
          N.declensionExampleTextSpan('og\n', color: colors.masculine),
          N.declensionExampleTextSpan('ps'),
          N.declensionExampleTextSpan('a', color: colors.masculine),
        ],
        highlightItem: true,
      ),
      masculinePlural: DeclensionTableCell(isEqualItem: true, children: [
        N.declensionExampleTextSpan('Slatk'),
        N.declensionExampleTextSpan('ih\n', color: colors.masculine),
        N.declensionExampleTextSpan('pas'),
        N.declensionExampleTextSpan('a', color: colors.masculine),
      ]),
      feminineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('e\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('e', color: colors.feminine),
      ]),
      femininePlural: DeclensionTableCell(isEqualItem: true, children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('ih\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('a', color: colors.feminine),
      ]),
      neuterSingular: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Vruć'),
          N.declensionExampleTextSpan('eg\n', color: colors.neuter),
          N.declensionExampleTextSpan('mor'),
          N.declensionExampleTextSpan('a', color: colors.neuter),
        ],
      ),
      neuterPlural: DeclensionTableCell(isEqualItem: true, children: [
        N.declensionExampleTextSpan('Vruć'),
        N.declensionExampleTextSpan('ih\n', color: colors.neuter),
        N.declensionExampleTextSpan('mor'),
        N.declensionExampleTextSpan('a', color: colors.neuter),
      ]),
    );
  }
}
