import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_cell.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table.dart';

class NominativDeclensionTable extends StatelessWidget {
  final DialectType dialect;

  const NominativDeclensionTable({
    Key? key,
    required this.dialect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = NavikaThemeColors.of(context);
    final isSerbian = dialect == DialectType.Serbia;

    return DeclensionTable(
      masculineSingular: DeclensionTableCell(children: [
        isSerbian
            ? N.declensionExampleTextSpan('Lep')
            : N.declensionExampleTextSpan('Lijep'),
        N.declensionExampleTextSpan('i\n', color: colors.masculine),
        N.declensionExampleTextSpan('jezi'),
        N.declensionExampleTextSpan('k', color: colors.masculine),
      ]),
      masculinePlural: DeclensionTableCell(children: [
        isSerbian
            ? N.declensionExampleTextSpan('Lep')
            : N.declensionExampleTextSpan('Lijep'),
        N.declensionExampleTextSpan('i\n', color: colors.masculine),
        N.declensionExampleTextSpan('jezic'),
        N.declensionExampleTextSpan('i', color: colors.masculine),
      ]),
      feminineSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('a\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('a', color: colors.feminine),
      ]),
      femininePlural: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Moj'),
        N.declensionExampleTextSpan('e\n', color: colors.feminine),
        N.declensionExampleTextSpan('kuć'),
        N.declensionExampleTextSpan('e', color: colors.feminine),
      ]),
      neuterSingular: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Vruć'),
        N.declensionExampleTextSpan('e\n', color: colors.neuter),
        isSerbian
            ? N.declensionExampleTextSpan('mlek')
            : N.declensionExampleTextSpan('mlijek'),
        N.declensionExampleTextSpan('o', color: colors.neuter),
      ]),
      neuterPlural: DeclensionTableCell(children: [
        N.declensionExampleTextSpan('Vruć'),
        N.declensionExampleTextSpan('a\n', color: colors.neuter),
        isSerbian
            ? N.declensionExampleTextSpan('mlek')
            : N.declensionExampleTextSpan('mlijek'),
        N.declensionExampleTextSpan('a', color: colors.neuter),
      ]),
    );
  }
}
