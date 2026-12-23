import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/config/config_notifier.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/auth/account_section.dart';
import 'package:navika/widgets/menus/cards/menu_row_card.dart';
import 'package:navika/widgets/settings/account_page.dart';
import 'package:navika/widgets/settings/dialect_examples.dart';
import 'package:navika/widgets/shared/nav_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/constants.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';

/// The variety to practice, the account and resetting the app.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _settings = SettingsNotifier();
  DialectType? _dialect;

  @override
  void initState() {
    super.initState();
    _settings.getAllSettings().then((settings) {
      if (mounted) setState(() => _dialect = settings.dialectType);
    });
  }

  Future<void> _setDialect(DialectType dialect) async {
    setState(() => _dialect = dialect);
    await _settings.setDialectType(dialect);
  }

  /// Puts every setting back to its default and starts over from the first
  /// run.
  Future<void> _reset() async {
    await _settings.resetSettings();
    if (!mounted) return;
    await Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => NHomePage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dialect = _dialect;
    final enableAuth = context.select<ConfigNotifier, bool>(
        (config) => config.state.config.enableAuth);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('settings')),
            ),
            Expanded(
              child: dialect == null
                  ? NSpinner()
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                      children: [
                        _SectionLabel(N.t('practice')),
                        _DialectCard(
                            selected: dialect, onSelected: _setDialect),
                        if (enableAuth || FLAG_PREMIUM_FEATURE)
                          _SectionLabel(N.t('account')),
                        if (enableAuth) const AccountSection(),
                        if (FLAG_PREMIUM_FEATURE) ...[
                          if (enableAuth) const SizedBox(height: 10),
                          _SettingsRow(
                            icon: Icons.person_outline,
                            title: N.t('account'),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => AccountPage(),
                              ),
                            ),
                          ),
                        ],
                        _SectionLabel(N.t('appSection')),
                        _SettingsRow(
                          icon: Icons.refresh,
                          title: N.t('resetSettings'),
                          isDestructive: true,
                          onTap: _reset,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
      child: Semantics(
        header: true,
        child: Text(
          text.toUpperCase(),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

/// An icon in a soft circle, as at the start of each settings card.
class _IconCircle extends StatelessWidget {
  const _IconCircle({
    required this.icon,
    required this.color,
    required this.background,
  });

  final IconData icon;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, color: color, size: 22),
    );
  }
}

/// The three varieties, each with how two words are said in it.
class _DialectCard extends StatelessWidget {
  const _DialectCard({required this.selected, required this.onSelected});

  final DialectType selected;
  final ValueChanged<DialectType> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 8),
            child: Row(
              children: [
                _IconCircle(
                  icon: Icons.language,
                  color: colorScheme.primary,
                  background: colorScheme.primaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        N.t('countryDialect'),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.3,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        N.t('dialectSettingDesc'),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          for (final dialect in DialectExamples.order)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: _DialectOption(
                dialect: dialect,
                selected: dialect == selected,
                onTap: () => onSelected(dialect),
              ),
            ),
        ],
      ),
    );
  }
}

class _DialectOption extends StatelessWidget {
  const _DialectOption({
    required this.dialect,
    required this.selected,
    required this.onTap,
  });

  final DialectType dialect;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final name = N.t(dialect.name.toLowerCase());
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: name,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        color: selected
            ? colorScheme.primaryContainer.withValues(alpha: 0.6)
            : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: selected ? colorScheme.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              children: [
                _RadioDot(selected: selected),
                const SizedBox(width: 14),
                SizedBox(
                  width: 76,
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DialectExamples(
                    dialect: dialect,
                    wordSize: 17,
                    meaningSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RadioDot extends StatelessWidget {
  const _RadioDot({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? colorScheme.primary : colorScheme.outline,
          width: 2,
        ),
      ),
      child: selected
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }
}

/// A tappable settings card: an icon, a title and a chevron.
class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  /// Shown in the pink of the case colors, like the mockup's reset row.
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final pink = NavikaThemeColors.of(context).caseColors(Cases.Gen);
    final color = isDestructive ? pink.accent : colorScheme.onSurface;
    return MenuRowCard(
      compact: true,
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          _IconCircle(
            icon: icon,
            color: isDestructive ? pink.accent : colorScheme.onSurface,
            background:
                isDestructive ? pink.container : colorScheme.primaryContainer,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsSwitch extends StatelessWidget {
  final String title;
  final String description;
  final bool value;
  final Function onChanged;

  const SettingsSwitch(
      {Key? key,
      required this.title,
      required this.value,
      required this.onChanged,
      required this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(FONT_SIZE),
      child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: FONT_SIZE * 0.5),
              child: Text(
                title,
                style: TextStyle(fontSize: FONT_SIZE * 1.4),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              description,
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            Switch(
              value: value,
              onChanged: (newVal) => {onChanged(newVal)},
            )
          ],
        ),
      ]),
    );
  }
}
