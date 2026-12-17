import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class DativLokativDeclensionTable extends StatelessWidget {
  const DativLokativDeclensionTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    return DeclensionTable(
      notes: [
        N.t('assibilation'),
        N.t('softLettersOmEm'),
      ],
      showEqualItemNote: true,
      borderedItemNote: N.t('sameAsInst'),
      masculineSingular: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Brz'),
          N.declensionExampleTextSpan('om\n', color: colors.masculine),
          N.declensionExampleTextSpan('ps'),
          N.declensionExampleTextSpan('u', color: colors.masculine),
          N.declensionExampleTextSpan('**'),
        ],
      ),
      masculinePlural: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Brz'),
          N.declensionExampleTextSpan('im\n', color: colors.masculine),
          N.declensionExampleTextSpan('ps'),
          N.declensionExampleTextSpan('ima', color: colors.masculine),
          N.declensionExampleTextSpan('*'),
        ],
        highlightItem: true,
      ),
      feminineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('oj\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('i', color: colors.feminine),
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
          N.declensionExampleTextSpan('em\n', color: colors.neuter),
          N.declensionExampleTextSpan('mor'),
          N.declensionExampleTextSpan('u', color: colors.neuter),
          N.declensionExampleTextSpan('**'),
        ],
      ),
      neuterPlural: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Crn'),
          N.declensionExampleTextSpan('im\n', color: colors.neuter),
          N.declensionExampleTextSpan('mor'),
          N.declensionExampleTextSpan('ima', color: colors.neuter),
        ],
        highlightItem: true,
      ),
    );
  }
}
