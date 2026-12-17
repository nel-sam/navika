import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/settings/account_page.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

/// One case: what it is for, and its exercises with how many of each are
/// mastered.
class CaseTypeMenu extends StatefulWidget {
  const CaseTypeMenu({super.key, required this.info});

  final CaseInfo info;

  @override
  State<CaseTypeMenu> createState() => _CaseTypeMenuState();
}

class _CaseTypeMenuState extends State<CaseTypeMenu> {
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
                return _LoadError(
                  onRetry: () =>
                      setState(() => _storeFuture = StudyStore.load()),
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
    final info = widget.info;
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
              _CaseHero(info: info, dialect: settings.dialectType),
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

/// The dark card at the top: the case's textile, its questions and what it
/// is for.
class _CaseHero extends StatelessWidget {
  const _CaseHero({required this.info, required this.dialect});

  final CaseInfo info;
  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onInverseSurface;
    final pattern = info.headerPatternAsset;

    return Material(
      color: colorScheme.inverseSurface,
      borderRadius: BorderRadius.circular(32),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 342 / 111,
            child: pattern != null
                ? SvgPicture.asset(
                    pattern,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  )
                : _RepeatedMotif(asset: info.motifAsset),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  info.question(dialect),
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text.rich(
                  TextSpan(
                    children: boldMarkup(
                      info.summary,
                      boldStyle: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.35,
                    color: textColor.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(N.t('progressLoadError'), textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: Text(N.t('retry'))),
          ],
        ),
      ),
    );
  }
}
