import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/widgets/auth/login_page.dart';
import 'package:navika/widgets/keyboard_message/keyboard_message_page.dart';
import 'package:navika/widgets/keyboard_message/keyboard_setup_card.dart';
import 'package:navika/widgets/menus/cards/menu_row_card.dart';
import 'package:navika/widgets/menus/main_menu.dart';
import 'package:navika/widgets/settings/dialect_setting_page.dart';
import 'package:navika/widgets/settings/settings_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/with_app_providers.dart';
import 'utilities/load_roboto.dart';

Widget _app(
  Widget home, {
  ThemeData? theme,
  Locale locale = const Locale('en', 'US'),
  Config config = const Config(enableAuth: false),
}) =>
    withAppProviders(
      config: config,
      MaterialApp(
        theme: theme ?? navikaLightTheme,
        locale: locale,
        supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: home,
      ),
    );

void main() {
  setUpAll(loadRoboto);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('the keyboard page does not mention Android on iOS',
      (tester) async {
    await tester
        .pumpWidget(_app(NHomePage(), config: const Config(enableAuth: false)));
    await tester.pumpAndSettle();

    expect(find.text('iPhone & iPad'), findsOneWidget);
    expect(find.textContaining('Android'), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  /// Opens the region page the way a first run does.
  Future<void> openRegions(WidgetTester tester,
      {Config config = const Config(enableAuth: false)}) async {
    await tester.pumpWidget(_app(NHomePage(), config: config));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardMessagePage), findsOneWidget);
    expect(find.byType(KeyboardSetupCard), findsNWidgets(2));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(DialectSettingPage), findsOneWidget);
    expect(await getIsFirstTimeSetting(), isTrue);
  }

  for (final (label, dialect) in [
    ('Serbia', DialectType.Serbia),
    ('Croatia', DialectType.Croatia),
    ('Bosnia', DialectType.Bosnia),
    ("I'm not sure", DialectType.Bosnia),
  ]) {
    testWidgets('choosing "$label" saves it and opens the menu',
        (tester) async {
      await openRegions(tester);
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();

      expect(find.byType(MainMenu), findsOneWidget);
      // Nothing to go back to: the first run is over.
      expect(Navigator.of(tester.element(find.byType(MainMenu))).canPop(),
          isFalse);
      expect((await SettingsNotifier().getAllSettings()).dialectType, dialect);
      expect(await getIsFirstTimeSetting(), isFalse);
    });
  }

  testWidgets('a logged-out user is asked to log in after the regions',
      (tester) async {
    await openRegions(tester, config: const Config(enableAuth: true));
    await tester.ensureVisible(find.text('Serbia'));
    await tester.tap(find.text('Serbia'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(MainMenu), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });

  testWidgets('a later launch asks a logged-out user to log in',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      SettingsKeys.isFirstTime.toString(): false,
    });
    await tester
        .pumpWidget(_app(NHomePage(), config: const Config(enableAuth: true)));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets("the menu's settings button opens Settings", (tester) async {
    SharedPreferences.setMockInitialValues({
      SettingsKeys.isFirstTime.toString(): false,
    });
    await tester.pumpWidget(_app(NHomePage()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  testWidgets('back from the regions returns to the keyboard page',
      (tester) async {
    await openRegions(tester);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardMessagePage), findsOneWidget);
  });

  for (final (themeName, theme) in [
    ('light', navikaLightTheme),
    ('dark', navikaDarkTheme),
  ]) {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
      testWidgets('both pages fit the smallest phone, $themeName, $locale',
          (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(_app(
          KeyboardMessagePage(onContinue: () {}),
          theme: theme,
          locale: locale,
        ));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(FilledButton).hitTestable(), findsOneWidget);

        await tester.pumpWidget(_app(
          const DialectSettingPage(),
          theme: theme,
          locale: locale,
        ));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.scrollUntilVisible(find.byType(FilledButton), 100);
        expect(tester.takeException(), isNull);
        expect(find.byType(MenuRowCard), findsWidgets);
      });
    }
  }
}
