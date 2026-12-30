import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/prepositions/preposition_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_drill.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_list.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/study_store_builder.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// The preposition levels, with how much of each is mastered.
class PrepositionsMenu extends StatelessWidget {
  const PrepositionsMenu({super.key});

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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
          child: NavPageHeader(title: N.t('prepositions')),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            itemCount: prepositionLevels.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final level = prepositionLevels[index];
              final keys = prepositionLevelKeys(level);
              return ExerciseRowCard(
                title: level.title(settings.dialectType),
                label: '+ ${CaseInfo.of(level.caseType).name}',
                progress: N.t(
                  'mastered',
                  inserts: [
                    store.masteredCount(keys).toString(),
                    keys.length.toString(),
                  ],
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        PrepositionDrill(level: level, store: store),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: NavChartButton(
            text: N.t('prepositionList'),
            chart: (_) => PrepositionList(dialect: settings.dialectType),
          ),
        ),
      ],
    );
  }
}
