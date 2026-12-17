import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class AkuzativDeclensionTable extends StatelessWidget {
  const AkuzativDeclensionTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    return DeclensionTable(
      borderedItemNote: N.t('sameAsNom'),
      showEqualItemNote: true,
      notes: [
        N.t('animateAkuzativ'),
        N.t('assibilation'),
      ],
      masculineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Star'),
        N.declensionExampleTextSpan('og\n', color: colors.masculine),
        N.declensionExampleTextSpan('konj'),
        N.declensionExampleTextSpan('a', color: colors.masculine),
        N.declensionExampleTextSpan('*'),
      ]),
      masculinePlural: DeclensionTableCell(
        isEqualItem: true,
        children: [
          N.declensionExampleTextSpan('Star'),
          N.declensionExampleTextSpan('e\n', color: colors.masculine),
          N.declensionExampleTextSpan('konj'),
          N.declensionExampleTextSpan('e', color: colors.masculine),
        ],
      ),
      feminineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('u\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('u', color: colors.feminine),
        N.declensionExampleTextSpan('**'),
      ]),
      femininePlural: DeclensionTableCell(
        isEqualItem: true,
        highlightItem: true,
        children: [
          N.declensionExampleTextSpan('Moj'),
          N.declensionExampleTextSpan('e\n', color: colors.feminine),
          N.declensionExampleTextSpan('kuć'),
          N.declensionExampleTextSpan('e', color: colors.feminine),
        ],
      ),
      neuterSingular: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Topl'),
          N.declensionExampleTextSpan('o\n', color: colors.neuter),
          N.declensionExampleTextSpan('piv'),
          N.declensionExampleTextSpan('o', color: colors.neuter),
        ],
        highlightItem: true,
      ),
      neuterPlural: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Topl'),
          N.declensionExampleTextSpan('a\n', color: colors.neuter),
          N.declensionExampleTextSpan('piv'),
          N.declensionExampleTextSpan('a', color: colors.neuter),
        ],
        highlightItem: true,
      ),
    );
  }
}
