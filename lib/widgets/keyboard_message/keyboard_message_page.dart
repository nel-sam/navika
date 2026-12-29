import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/keyboard_message/keyboard_setup_card.dart';
import 'package:navika/widgets/shared/nav_pill_button.dart';

/// First-run page: the app needs a Croatian, Bosnian or Serbian keyboard,
/// with links to each platform's instructions for adding one.
class KeyboardMessagePage extends StatelessWidget {
  const KeyboardMessagePage({super.key, required this.onContinue});

  final VoidCallback onContinue;

  static final _androidUrl =
      Uri.parse('https://support.google.com/gboard/answer/7068494');
  static final _iosUrl = Uri.parse(
    'https://support.apple.com/guide/iphone/add-or-change-keyboards-iph73b71eb/ios',
  );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      N.t('appTitle'),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Dobar dan!',
                      style: TextStyle(
                        fontSize: 38,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      N.t('serbocroatian_keyboard_needed'),
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildKeyboard(colorScheme),
                    const SizedBox(height: 14),
                    Row(
                      spacing: 10,
                      children: [
                        for (final (title, uri) in [
                          ('iPhone & iPad', _iosUrl),
                          // App Review rejects mentions of Android in the iOS app.
                          if (defaultTargetPlatform != TargetPlatform.iOS)
                            ('Android', _androidUrl),
                        ])
                          Expanded(
                            child: KeyboardSetupCard(
                              title: title,
                              subtitle: N.t('setupGuide'),
                              uri: uri,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
              child: NavPillButton(
                label: N.t('continue'),
                onPressed: onContinue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyboard(ColorScheme colorScheme) {
    final borderRadius = BorderRadius.circular(32);
    return Center(
      child: ConstrainedBox(
        // Keeps Continue and the links in view on a tablet.
        constraints: const BoxConstraints(maxWidth: 480),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: borderRadius),
          // The picture is as dark as the dark page.
          foregroundDecoration: colorScheme.brightness == Brightness.dark
              ? BoxDecoration(
                  borderRadius: borderRadius,
                  border: Border.all(
                    color: colorScheme.onInverseSurface.withValues(alpha: 0.15),
                  ),
                )
              : null,
          child: AspectRatio(
            aspectRatio: 342 / 250,
            child: SvgPicture.asset(
              'assets/banners/keyboard.svg',
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}
