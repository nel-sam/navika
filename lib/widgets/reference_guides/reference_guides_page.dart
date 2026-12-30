import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_chart.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_list.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/reference_guides/verb_reference_page.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';

/// Every guide and chart in one place, to look something up without starting
/// a drill.
class ReferenceGuidesPage extends StatelessWidget {
  const ReferenceGuidesPage({super.key, required this.dialect});

  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final rows = [
      NReferenceRowCard(
        icon: Icons.table_chart_outlined,
        title: N.t('declensionGuide'),
        label: SbcLabels.cases,
        onTap: () => _open(context, DeclensionGuide(dialect: dialect)),
      ),
      NReferenceRowCard(
        icon: Icons.swap_horiz,
        title: N.t('verbCharts'),
        label: SbcLabels.verbs,
        onTap: () => _open(context, VerbReferencePage(dialect: dialect)),
      ),
      NReferenceRowCard(
        icon: Icons.place_outlined,
        title: N.t('prepositionList'),
        label: SbcLabels(dialect).prepositions,
        onTap: () => _open(context, PrepositionList(dialect: dialect)),
      ),
      NReferenceRowCard(
        icon: Icons.pin_outlined,
        title: N.t('numberGuide'),
        label: SbcLabels.numbers,
        onTap: () => _open(context, NumberGuide(dialect: dialect)),
      ),
      NReferenceRowCard(
        icon: Icons.sort_by_alpha,
        title: N.t('cyrillicChart'),
        label: SbcLabels.cyrillic,
        onTap: () => _open(context, const CyrillicChart()),
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('referenceGuides')),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                itemCount: rows.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) => rows[index],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
}
