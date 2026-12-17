import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

/// The number exercises, with how many of each are mastered.
class NumberMenu extends StatefulWidget {
  const NumberMenu({super.key});

  @override
  State<NumberMenu> createState() => _NumberMenuState();
}

class _NumberMenuState extends State<NumberMenu> {
  late Future<StudyStore> _storeFuture = StudyStore.load();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SettingsConsumerWrapper(
          getChildWidget: (settings) => FutureBuilder<StudyStore>(
            future: _storeFuture,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(N.t('progressLoadError'),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => setState(
                            () => _storeFuture = StudyStore.load(),
                          ),
                          child: Text(N.t('retry')),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final store = snapshot.data;
              if (store == null) return const Center(child: NSpinner());
              return ListenableBuilder(
                listenable: store,
                builder: (context, _) => _buildContent(settings, store),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Settings settings, StudyStore store) {
    final keys = countingDrillPoolKeys(dialect: settings.dialectType);
    final title = N.t('counting');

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
                title: title,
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
                      title: title,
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
