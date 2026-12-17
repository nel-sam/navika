import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/study_store_builder.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// The number exercises, with how many of each are mastered.
class NumberMenu extends StatelessWidget {
  const NumberMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: StudyStoreBuilder(
          builder: (settings, store) => _buildContent(context, settings, store),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    Settings settings,
    StudyStore store,
  ) {
    final keys = countingDrillPoolKeys(dialect: settings.dialectType);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
          child: NavPageHeader(title: N.t('numbers')),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            children: [
              ExerciseRowCard(
                title: N.t('counting'),
                label: SbcLabels.counting,
                progress: N.t(
                  'mastered',
                  inserts: [
                    store.masteredCount(keys).toString(),
                    keys.length.toString(),
                  ],
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CaseDrill.counting(
                      title: N.t('numbers'),
                      store: store,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: NavChartButton(
            text: N.t('numberGuide'),
            chart: (_) => NumberGuide(dialect: settings.dialectType),
          ),
        ),
      ],
    );
  }
}
