import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class VokativDeclensionTable extends StatelessWidget {
  const VokativDeclensionTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    return DeclensionTable(
      borderedItemNote: N.t('sameAsNom'),
      notes: [N.t('mascSingVok')],
      masculineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Pošten'),
        N.declensionExampleTextSpan('i\n', color: colors.masculine),
        N.declensionExampleTextSpan('čovječ'),
        N.declensionExampleTextSpan('e*', color: colors.masculine),
      ]),
      masculinePlural: DeclensionTableCell(
        highlightItem: true,
        children: [N.declensionExampleTextSpan('Glasni\ndečki!')],
      ),
      feminineSingular: DeclensionTableCell(
        children: [
          N.declensionExampleTextSpan('Draga\n'),
          N.declensionExampleTextSpan('Žen'),
          N.declensionExampleTextSpan('o', color: colors.feminine),
          N.declensionExampleTextSpan('!'),
        ],
      ),
      femininePlural: DeclensionTableCell(
        highlightItem: true,
        children: [N.declensionExampleTextSpan('Drage\nžene!')],
      ),
      neuterSingular: DeclensionTableCell(
        highlightItem: true,
        children: [N.declensionExampleTextSpan('Plavo\nmore!')],
      ),
      neuterPlural: DeclensionTableCell(
        highlightItem: true,
        children: [N.declensionExampleTextSpan('Plava\nmora!')],
      ),
    );
  }
}
