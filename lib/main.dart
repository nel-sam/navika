import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:navika/state/guidance_flags.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:localization/localization.dart';
import 'package:navika/constants.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/config/config_notifier.dart';
import 'package:navika/widgets/keyboard_message/keyboard_message_page.dart';
import 'package:navika/widgets/menus/main_menu.dart';
import 'package:navika/widgets/settings/dialect_setting_page.dart';
import 'package:navika/widgets/shared/ad_card.dart';
import 'package:navika/widgets/shared/keyboard_inset_above_footer.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // One-time guidance counts as seen until this loads, a moment after launch.
  unawaited(GuidanceFlags.load());
  MobileAds.instance.initialize();

  final RequestConfiguration requestConfiguration = RequestConfiguration(
      ageRestrictedTreatment: AgeRestrictedTreatment.unspecified);
  MobileAds.instance.updateRequestConfiguration(requestConfiguration);

  runApp(const NavikaApp());
}

Future<bool> getIsFirstTimeSetting() async {
  final preferences = (await SharedPreferences.getInstance());
  final isFirstTime =
      (preferences.getBool(SettingsKeys.isFirstTime.toString()) ?? true);
  return isFirstTime;
}

class NavikaApp extends StatelessWidget {
  const NavikaApp({super.key, this.showAds = true, this.configService});

  /// Tests turn this off: the banner ad needs the native ads SDK.
  final bool showAds;

  /// Calls the API when not given; tests pass a local one.
  final ConfigService? configService;

  @override
  Widget build(BuildContext context) {
    // The app never waits for the config: until it arrives, or when it
    // fails, sessions use the local study tuning.
    return ChangeNotifierProvider(
      create: (_) => ConfigNotifier(configService: configService)..load(),
      child: _buildApp(),
    );
  }

  Widget _buildApp() {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: APP_NAME,
      localizationsDelegates: [
        LocalJsonLocalization.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        const Locale('en', 'US'),
        const Locale('es', 'MX'),
      ],
      theme: navikaLightTheme,
      darkTheme: navikaDarkTheme,
      themeMode: ThemeMode.system,
      home: NHomePage(),
      builder: (context, child) {
        return ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: Column(
            children: [
              Expanded(
                child: KeyboardInsetAboveFooter(
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
              if (showAds)
                const SafeArea(
                  top: false,
                  child: AdCard(),
                ),
            ],
          ),
        );
      },
    );
  }
}

class NHomePage extends StatefulWidget {
  @override
  State<NHomePage> createState() => _NHomePageState();
}

class _NHomePageState extends State<NHomePage> {
  late Future<bool> _isFirstTime;

  @override
  void initState() {
    super.initState();
    _isFirstTime = _loadIsFirstTime();
  }

  Future<bool> _loadIsFirstTime() async {
    try {
      return await getIsFirstTimeSetting();
    } catch (error, stackTrace) {
      FlutterError.reportError(FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'navika',
        context: ErrorDescription('while loading startup preferences'),
      ));
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
        future: _isFirstTime,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return NSpinner();
          }
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('startupSettingsError'.i18n()),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isFirstTime = _loadIsFirstTime();
                        });
                      },
                      child: Text('retry'.i18n()),
                    ),
                  ],
                ),
              ),
            );
          }
          if (!snapshot.requireData) return MainMenu();
          return KeyboardMessagePage(
            onContinue: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const DialectSettingPage(),
              ),
            ),
          );
        });
  }
}
