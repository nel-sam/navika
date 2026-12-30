import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';
import 'package:navika/widgets/menus/case_type_menu.dart';
import 'package:navika/widgets/menus/cards/menu_row_card.dart';
import 'package:navika/widgets/menus/cards/tile_menu_card.dart';
import 'package:navika/widgets/menus/prepositions_menu.dart';
import 'package:navika/widgets/menus/specific_words_page.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// Practice of chosen words and of prepositions, the seven cases as tiles, and a mixed drill of
/// all of them.
class CasesMenu extends StatelessWidget {
  const CasesMenu({super.key});

  void _open(BuildContext context, Widget destination) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => destination));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final navikaColors = NavikaThemeColors.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SettingsConsumerWrapper(
          getChildWidget: (settings) {
            final tiles = <Widget>[
              for (final info in CaseInfo.all)
                TileMenuCard(
                  transLabel: info.name,
                  label: info.question(settings.dialectType),
                  topLabel: info.meaning,
                  topLabelColor: colorScheme.onSurfaceVariant,
                  backgroundColor:
                      navikaColors.caseColors(info.caseType).container,
                  titleColor: colorScheme.onSurface,
                  labelColor: navikaColors.caseColors(info.caseType).accent,
                  imageAssetPath: info.motifAsset,
                  imageHeightFactor: 0.3,
                  onTap: () => _open(context, CaseTypeMenu(info: info)),
                ),
              TileMenuCard(
                transLabel: N.t('allCases'),
                label: SbcLabels.allCases,
                backgroundColor: navikaColors.caseColors(Cases.All).container,
                titleColor: colorScheme.onInverseSurface,
                labelColor: navikaColors.caseColors(Cases.All).accent,
                imageAtStart: true,
                image: SvgPicture.asset(
                  'assets/case-motifs/all-cases-motif-strip.svg',
                  height: 34,
                  excludeFromSemantics: true,
                ),
                onTap: () => _open(
                  context,
                  CaseDrill(
                    caseType: Cases.All,
                    exerciseType: ExerciseTypes.unspecified,
                    title: N.t('allCases'),
                  ),
                ),
              ),
            ];

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
                  child: NavPageHeader(title: N.t('cases')),
                ),
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                        sliver: SliverToBoxAdapter(
                          child: MenuRowCard(
                            onTap: () =>
                                _open(context, const SpecificWordsPage()),
                            child: _RowLabel(
                              title: N.t('specificWords'),
                              label:
                                  SbcLabels(settings.dialectType).specificWords,
                            ),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                        sliver: SliverToBoxAdapter(
                          child: MenuRowCard(
                            onTap: () =>
                                _open(context, const PrepositionsMenu()),
                            child: _RowLabel(
                              title: N.t('prepositions'),
                              label:
                                  SbcLabels(settings.dialectType).prepositions,
                            ),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                        sliver: SliverLayoutBuilder(
                          builder: (context, constraints) {
                            final tileWidth =
                                (constraints.crossAxisExtent - 14) / 2;
                            return SliverGrid.count(
                              crossAxisCount: 2,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              // At most 142 high, so every case fits on a tablet.
                              childAspectRatio: math.max(1.28, tileWidth / 142),
                              children: tiles,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NavChartButton(
                    text: N.t('declensionGuide'),
                    chart: (_) =>
                        DeclensionGuide(dialect: settings.dialectType),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RowLabel extends StatelessWidget {
  const _RowLabel({required this.title, required this.label});

  final String title;

  /// The Serbo-Croatian name.
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.4,
            color: colorScheme.onSurface,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
