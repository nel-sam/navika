import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
import 'package:navika/widgets/menus/cards/hero_menu_card.dart';
import 'package:navika/widgets/menus/cards/tile_menu_card.dart';
import 'package:navika/widgets/menus/cards/wide_menu_card.dart';
import 'package:navika/widgets/menus/cases_menu.dart';
import 'package:navika/widgets/menus/number_menu.dart';
import 'package:navika/widgets/menus/verb_menu.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/settings/settings_page.dart';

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
          getChildWidget: (settings) => SingleChildScrollView(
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
                    _SettingsCircle(
                      onPressed: () => _open(context, SettingsPage()),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                HeroMenuCard(
                  transLabel: N.t('homeTitleCases'),
                  label: SbcLabels.cases,
                  imageAssetPath: 'assets/banners/home-cases-hero-kilim.svg',
                  onTap: () => _open(context, const CasesMenu()),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1,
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
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1,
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
                          imageAssetPath: 'assets/home/home-verbs-chevrons.svg',
                          imageHeightFactor: 0.45,
                          onTap: () => _open(context, VerbMenu()),
                        ),
                      ),
                    ),
                  ],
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
    );
  }
}

class _SettingsCircle extends StatelessWidget {
  const _SettingsCircle({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: N.t('settings'),
      child: Material(
        color: colorScheme.surfaceContainerLow,
        shape: const CircleBorder(),
        elevation: 3,
        shadowColor: colorScheme.shadow.withValues(alpha: 0.3),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: 56,
            height: 56,
            child: Icon(Icons.tune, color: colorScheme.primary),
          ),
        ),
      ),
    );
  }
}
