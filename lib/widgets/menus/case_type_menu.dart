import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/cards/menu_hero_card.dart';
import 'package:navika/widgets/menus/study_store_builder.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/settings/account_page.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// One case: what it is for, and its exercises with how many of each are
/// mastered.
class CaseTypeMenu extends StatelessWidget {
  const CaseTypeMenu({super.key, required this.info});

  final CaseInfo info;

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
    final rows = <Widget>[];
    for (final exerciseType in info.exerciseTypes) {
      final isPremiumOnly =
          exerciseType == ExerciseTypes.case_nouns_and_adjectives;
      if (isPremiumOnly && !FLAG_PREMIUM_FEATURE) continue;
      final keys = caseDrillPoolKeys(
        caseType: info.caseType,
        exerciseType: exerciseType,
        dialect: settings.dialectType,
        isPremium: settings.isPremium,
      );
      // Some cases have no exercises of a type, e.g. vocative pronouns.
      if (keys.isEmpty && !(isPremiumOnly && !settings.isPremium)) continue;
      final isLocked = isPremiumOnly && !settings.isPremium;
      final (title, label) = _labels(exerciseType, settings.dialectType);

      rows.add(
        ExerciseRowCard(
          title: title,
          label: label,
          progress: isLocked
              ? N.t('premiumLocked')
              : N.t(
                  'mastered',
                  inserts: [
                    store.masteredCount(keys).toString(),
                    keys.length.toString(),
                  ],
                ),
          isLocked: isLocked,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => isLocked
                  ? AccountPage()
                  : CaseDrill(
                      caseType: info.caseType,
                      exerciseType: exerciseType,
                      title: info.name,
                      store: store,
                    ),
            ),
          ),
        ),
      );
      rows.add(const SizedBox(height: 14));
    }

    final pattern = info.headerPatternAsset;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
          child: NavPageHeader(title: info.name),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            children: [
              MenuHeroCard(
                header: pattern != null
                    ? SvgPicture.asset(
                        pattern,
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      )
                    : _RepeatedMotif(asset: info.motifAsset),
                headerAspectRatio: 342 / 111,
                title: info.question(settings.dialectType),
                summary: info.summary,
              ),
              const SizedBox(height: 18),
              if (rows.isEmpty)
                Center(child: Text(N.t('noExercises')))
              else
                ...rows,
            ],
          ),
        ),
      ],
    );
  }

  (String, String) _labels(ExerciseTypes type, DialectType dialect) =>
      switch (type) {
        ExerciseTypes.case_personal_pronouns => (
            N.t('personalPronouns'),
            SbcLabels(dialect).personalPronouns,
          ),
        ExerciseTypes.case_adjectives => (
            N.t('adjectives'),
            SbcLabels(dialect).adjectives,
          ),
        ExerciseTypes.case_nouns_and_adjectives => (
            N.t('nouns_and_adjectives'),
            SbcLabels(dialect).nounsAndAdjectives,
          ),
        _ => (N.t('nouns'), SbcLabels.nouns),
      };
}

/// A case motif repeated across the hero, for cases without their own
/// header textile.
class _RepeatedMotif extends StatelessWidget {
  const _RepeatedMotif({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxHeight * 0.42;
        final gap = size * 0.25;
        final count =
            ((constraints.maxWidth + gap) / (size + gap)).floor().clamp(1, 20);
        final row = Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (var index = 0; index < count; index++)
              SvgPicture.asset(
                asset,
                height: size,
                excludeFromSemantics: true,
              ),
          ],
        );
        return Padding(
          padding: EdgeInsets.symmetric(vertical: gap),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [row, row],
          ),
        );
      },
    );
  }
}
