import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/auth/pro_pages.dart';
import 'package:navika/widgets/coach/coach.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
import 'package:navika/widgets/menus/cards/hero_menu_card.dart';
import 'package:navika/widgets/menus/cards/tile_menu_card.dart';
import 'package:navika/widgets/menus/cards/wide_menu_card.dart';
import 'package:navika/widgets/menus/cases_menu.dart';
import 'package:navika/widgets/menus/number_menu.dart';
import 'package:navika/widgets/menus/verb_menu.dart';
import 'package:navika/widgets/reference_guides/reference_guides_page.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/settings/settings_page.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_banner.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';
import 'package:nrs_flutter_lib/widgets/n_settings_button.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  void _open(BuildContext context, Widget destination) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => destination));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final navikaColors = NavikaThemeColors.of(context);
    final isDark = colorScheme.brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: SettingsConsumerWrapper(
          // At the top, also when the menu is shorter than the screen.
          getChildWidget: (settings) => Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${APP_NAME[0].toUpperCase()}${APP_NAME.substring(1)}',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                height: 1.0,
                                letterSpacing: -1.2,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              SbcLabels(settings.dialectType).practiceDaily,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      NSettingsButton(
                        tooltip: N.t('settings'),
                        onPressed: () => _open(context, SettingsPage()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  NProBanner(
                    title: N.t('proBanner'),
                    benefits: [
                      N.t('proBenefitCases'),
                      N.t('proBenefitCoach'),
                      N.t('proBenefitNoAds'),
                    ],
                    failed: N.t('accountActionFailed'),
                    proPages: proPages,
                  ),
                  HeroMenuCard(
                    transLabel: N.t('homeTitleCases'),
                    label: SbcLabels.cases,
                    imageAssetPath: 'assets/banners/home-cases-hero-kilim.svg',
                    onTap: () => _open(context, const CasesMenu()),
                  ),
                  const SizedBox(height: 14),
                  NReferenceRowCard(
                    icon: Icons.menu_book_outlined,
                    title: N.t('referenceGuides'),
                    onTap: () => _open(
                      context,
                      ReferenceGuidesPage(dialect: settings.dialectType),
                    ),
                  ),
                  const SizedBox(height: 14),
                  WideMenuCard(
                    transLabel: N.t('coach'),
                    label: SbcLabels.coach,
                    imageAssetPath: 'assets/home/home-coach-speech-bubble.svg',
                    onTap: () => _open(
                      context,
                      Coach(dialect: settings.dialectType),
                    ),
                  ),
                  const SizedBox(height: 14),
                  LayoutBuilder(
                    builder: (context, constraints) => SizedBox(
                      height: math.min((constraints.maxWidth - 14) / 2, 155),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: TileMenuCard(
                              transLabel: N.t('numbers'),
                              label: SbcLabels.numbers,
                              backgroundColor: navikaColors.numbersContainer,
                              titleColor: colorScheme.onSurface,
                              labelColor: navikaColors.onNumbersContainer,
                              imageAssetPath:
                                  'assets/home/home-numbers-digit-seven.svg',
                              imageHeightFactor: 0.48,
                              onTap: () => _open(context, const NumberMenu()),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: TileMenuCard(
                              transLabel: N.t('verbs'),
                              label: SbcLabels.verbs,
                              // The light blue chevrons need a dark tile.
                              backgroundColor: isDark
                                  ? colorScheme.surfaceContainerHigh
                                  : colorScheme.primary,
                              titleColor: isDark
                                  ? colorScheme.onSurface
                                  : colorScheme.onPrimary,
                              labelColor: colorScheme.inversePrimary,
                              imageAssetPath:
                                  'assets/home/home-verbs-chevrons.svg',
                              imageHeightFactor: 0.45,
                              onTap: () => _open(context, VerbMenu()),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  WideMenuCard(
                    transLabel: N.t('cyrillic'),
                    label: SbcLabels.cyrillic,
                    imageAssetPath: 'assets/home/home-cyrillic-letter-tshe.svg',
                    onTap: () => _open(context, const CyrillicDrill()),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
