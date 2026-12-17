import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_drill.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/cards/menu_hero_card.dart';
import 'package:navika/widgets/menus/study_store_builder.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// The verb tenses to drill, with how many verbs of each are mastered.
class VerbMenu extends StatelessWidget {
  const VerbMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: StudyStoreBuilder(
          builder: (settings, store) => Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
                child: NavPageHeader(title: N.t('verbs')),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  children: [
                    MenuHeroCard(
                      header: SvgPicture.asset(
                        'assets/verbs/verbs-menu-header-pattern.svg',
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                      headerAspectRatio: 342 / 169,
                      title: SbcLabels.verbs,
                      summary: N.t('verbMenuDesc'),
                    ),
                    const SizedBox(height: 18),
                    _tenseRow(context, settings, store, VerbTenses.Present),
                    const SizedBox(height: 14),
                    _tenseRow(context, settings, store, VerbTenses.PastPerfect),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tenseRow(
    BuildContext context,
    Settings settings,
    StudyStore store,
    VerbTenses tense,
  ) {
    final labels = SbcLabels(settings.dialectType);
    final isPast = tense == VerbTenses.PastPerfect;
    final keys = [
      for (final item in verbDrillPool(
        tense: tense,
        dialect: settings.dialectType,
      ))
        item.studyKey,
    ];
    return ExerciseRowCard(
      title: N.t(isPast ? 'pastTense' : 'presentTense'),
      label: isPast ? labels.pastTense : labels.presentTense,
      progress: N.t(
        'mastered',
        inserts: ['${store.masteredCount(keys)}', '${keys.length}'],
      ),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => VerbDrill(tense: tense, store: store),
        ),
      ),
    );
  }
}
