import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/widgets/keyboard_message/keyboard_message_page.dart';
import 'package:navika/widgets/settings/account_page.dart';
import 'package:navika/widgets/settings/settings_page.dart';
import 'package:nrs_flutter_lib/widgets/n_account_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/with_app_providers.dart';
import 'utilities/load_roboto.dart';

Widget _app({
  ThemeData? theme,
  Locale locale = const Locale('en', 'US'),
  Config config = const Config(),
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
        home: const SettingsPage(),
      ),
    );

/// Whether the variety called [name] is shown as chosen.
bool _isChecked(WidgetTester tester, String name) =>
    isSemantics(isChecked: true).matches(
      tester.getSemantics(find.bySemanticsLabel(name)),
      {},
    );

void main() {
  setUpAll(loadRoboto);
  setUp(() => SharedPreferences.setMockInitialValues({
        SettingsKeys.isFirstTime.toString(): false,
        SettingsKeys.dialectType.toString(): DialectType.Bosnia.name,
      }));

  testWidgets('choosing a variety saves it', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    expect(_isChecked(tester, 'Bosnia'), isTrue);
    expect(_isChecked(tester, 'Serbia'), isFalse);

    await tester.tap(find.bySemanticsLabel('Serbia'));
    await tester.pumpAndSettle();
    expect(_isChecked(tester, 'Serbia'), isTrue);
    expect(_isChecked(tester, 'Bosnia'), isFalse);
    expect(
      (await SettingsNotifier().getAllSettings()).dialectType,
      DialectType.Serbia,
    );
  });

  testWidgets('account opens the account page', skip: !FLAG_PREMIUM_FEATURE,
      (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Account'));
    await tester.pumpAndSettle();
    expect(find.byType(AccountPage), findsOneWidget);
  });

  testWidgets('account is hidden until premium is offered',
      skip: FLAG_PREMIUM_FEATURE, (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    expect(find.text('Account'), findsNothing);
  });

  testWidgets('the account section shows the login button when auth is on',
      (tester) async {
    await tester.pumpWidget(_app(config: const Config(enableAuth: true)));
    await tester.pumpAndSettle();

    expect(find.text('ACCOUNT'), findsOneWidget);
    expect(find.byType(NAccountSection), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('the account section is hidden when auth is off', (tester) async {
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.byType(NAccountSection), findsNothing);
    expect(find.text('Login'), findsNothing);
  });

  testWidgets('reset starts the first run over with nothing behind it',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      SettingsKeys.isFirstTime.toString(): false,
      SettingsKeys.dialectType.toString(): DialectType.Serbia.name,
    });
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset settings'));
    await tester.pumpAndSettle();

    expect(find.byType(KeyboardMessagePage), findsOneWidget);
    expect(find.byType(SettingsPage), findsNothing);
    expect(
      Navigator.of(tester.element(find.byType(KeyboardMessagePage))).canPop(),
      isFalse,
    );
    final settings = await SettingsNotifier().getAllSettings();
    expect(settings.dialectType, DialectType.Bosnia);
    expect(await getIsFirstTimeSetting(), isTrue);
  });

  for (final (themeName, theme) in [
    ('light', navikaLightTheme),
    ('dark', navikaDarkTheme),
  ]) {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
      testWidgets('fits the smallest phone, $themeName, $locale',
          (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(theme: theme, locale: locale));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
