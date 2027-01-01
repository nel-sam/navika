import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:navika/state/study/study_store.dart';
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
import 'package:navika/widgets/auth/login_page.dart';
import 'package:navika/widgets/keyboard_message/keyboard_message_page.dart';
import 'package:navika/widgets/menus/main_menu.dart';
import 'package:navika/widgets/settings/dialect_setting_page.dart';
import 'package:navika/widgets/shared/ad_card.dart';
import 'package:navika/widgets/shared/keyboard_inset_above_footer.dart';
import 'package:navika/widgets/shared/max_width_content.dart';
import 'package:navika/widgets/shared/tablet_scale.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:nrs_flutter_lib/auth/n_auth_service.dart';
import 'package:nrs_flutter_lib/auth/n_token_storage.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';
import 'package:nrs_flutter_lib/pro/n_unless_pro.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync_observer.dart';
import 'package:nrs_flutter_lib/update/n_app_version.dart';
import 'package:nrs_flutter_lib/update/n_update_gate.dart';
import 'package:nrs_flutter_lib/update/n_update_labels.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  NAuthService.config = AUTH_CONFIG;
  NApiClient.defaultBaseUrl = LANG_COACH_API_HOST;
  NStudySync.instance = NStudySync(app: 'navika', books: [StudyStore.book]);
  NProNotifier.instance = NProNotifier(config: PRO_CONFIG);
  unawaited(NProNotifier.instance?.start());
  // Before runApp: the config load and the login state both read tokens.
  try {
    await NTokenStorage().clearIfReinstalled();
  } catch (error) {
    // Never block the app from starting; the old session stays at worst.
    debugPrint('Install check failed: ${error.runtimeType}');
  }
  // Before runApp: the first API call sends the version.
  await NAppVersion.load();
  // One-time guidance counts as seen until this loads, a moment after launch.
  unawaited(GuidanceFlags.load());
  // Configure before initialize: initialize holds the Ads lock on another
  // thread while it waits for WebView to start on the main thread. A
  // configure call after it waited for that lock on the main thread, a
  // deadlock that kept the app on the splash screen (mostly after a data wipe).
  final RequestConfiguration requestConfiguration = RequestConfiguration(
      ageRestrictedTreatment: AgeRestrictedTreatment.unspecified);
  MobileAds.instance.updateRequestConfiguration(requestConfiguration);
  MobileAds.instance.initialize();

  runApp(const NavikaApp());
}

Future<bool> getIsFirstTimeSetting() async {
  final preferences = (await SharedPreferences.getInstance());
  final isFirstTime =
      (preferences.getBool(SettingsKeys.isFirstTime.toString()) ?? true);
  return isFirstTime;
}

class NavikaApp extends StatelessWidget {
  const NavikaApp(
      {super.key, this.showAds = true, this.configService, this.authNotifier});

  /// Tests turn this off: the banner ad needs the native ads SDK.
  final bool showAds;

  /// Calls the API when not given; tests pass a local one.
  final ConfigService? configService;

  /// Defaults to the real Clerk sign-in.
  final NAuthNotifier? authNotifier;

  @override
  Widget build(BuildContext context) {
    // The home page waits for the config, to know whether to ask for a
    // login; when it fails, sessions use the local study tuning.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ConfigNotifier(configService: configService)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final auth = authNotifier ?? NAuthNotifier();
            NStudySync.instance?.attach(auth);
            NProNotifier.instance?.attach(auth);
            return auth..load();
          },
        ),
      ],
      child: _buildApp(),
    );
  }

  Widget _buildApp() {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorObservers: [NStudySyncObserver()],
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
        return NUpdateGate(
          minSupportedVersion: context.select<ConfigNotifier, String?>(
            (config) => config.state.config.minSupportedVersion,
          ),
          listing: STORE_LISTING,
          labels: NUpdateLabels(
            title: 'update_title'.i18n(),
            details: 'update_details'.i18n(),
            button: 'update_button'.i18n(),
          ),
          onReturn: () => context.read<ConfigNotifier>().refresh(),
          child: ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Column(
              children: [
                Expanded(
                  child: KeyboardInsetAboveFooter(
                    child: TabletScale(
                      child: MaxWidthContent(
                        child: child ?? const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
                if (showAds)
                  // Pro removes the ads.
                  const NUnlessPro(
                    child: SafeArea(top: false, child: AdCard()),
                  ),
              ],
            ),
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

  // Decided once, when the config and login state have loaded: logging out
  // later in Settings keeps the menu.
  bool? _askLogin;

  void _openMainMenu() => setState(() => _askLogin = false);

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
    final isConfigLoaded =
        context.select<ConfigNotifier, bool>((config) => config.state.isLoaded);
    final isAuthLoaded =
        context.select<NAuthNotifier, bool>((auth) => auth.isLoaded);
    final enableAuth = context.select<ConfigNotifier, bool>(
        (config) => config.state.config.enableAuth);
    // Always built, so the preference future has a listener even when it
    // fails before the config and login state load.
    return FutureBuilder<bool>(
        future: _isFirstTime,
        builder: (context, snapshot) {
          // Whether to ask for a login waits for both.
          if (snapshot.connectionState != ConnectionState.done ||
              !isConfigLoaded ||
              !isAuthLoaded) {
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
          if (!snapshot.requireData) {
            final askLogin = _askLogin ??=
                enableAuth && !context.read<NAuthNotifier>().isLoggedIn;
            if (askLogin) {
              return LoginPage(onSkip: _openMainMenu, onLogin: _openMainMenu);
            }
            return MainMenu();
          }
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
