import 'package:material_ui/material_ui.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/menus/cards/menu_row_card.dart';
import 'package:navika/widgets/settings/dialect_examples.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_pill_button.dart';
import 'package:navika/widgets/shared/stitch_border.dart';

/// First-run page: pick the variety to practice, by how two words differ.
class DialectSettingPage extends StatelessWidget {
  const DialectSettingPage({super.key});

  /// Saves the choice, ends the first run and opens the home page: the login
  /// page when logged out, else the main menu.
  Future<void> _choose(BuildContext context, DialectType dialect) async {
    final settings = SettingsNotifier();
    await settings.setDialectType(dialect);
    await settings.setBoolSetting(SettingsKeys.isFirstTime, false);
    if (!context.mounted) return;
    await Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => NHomePage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('chooseRegion')),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                children: [
                  _buildHero(context),
                  const SizedBox(height: 16),
                  for (final dialect in DialectExamples.order) ...[
                    MenuRowCard(
                      onTap: () => _choose(context, dialect),
                      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
                      child: _buildRegion(context, dialect),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 4),
                  NavPillButton(
                    label: N.t('skip'),
                    isPrimary: false,
                    onPressed: () => _choose(context, DialectType.Bosnia),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    N.t('regionChangeLater'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final stitchColor = NavikaThemeColors.of(context).verbsStitch;
    return NavHeroCard(
      child: Column(
        children: [
          StitchBorder.small(color: stitchColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              children: [
                Text(
                  N.t('dialectTitle'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    color: colorScheme.onInverseSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  N.t('dialectDesc'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0,
                    color: colorScheme.inversePrimary,
                  ),
                ),
              ],
            ),
          ),
          StitchBorder.small(color: stitchColor, pointsDown: false),
        ],
      ),
    );
  }

  Widget _buildRegion(BuildContext context, DialectType dialect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          N.t(dialect.name.toLowerCase()),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.2,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        DialectExamples(dialect: dialect),
      ],
    );
  }
}
