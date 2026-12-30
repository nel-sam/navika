import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/widgets/keyboard_message/keyboard_message_page.dart';
import 'package:navika/widgets/menus/main_menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fixed_config_service.dart';
import 'support/with_app_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('missing first-time preference starts onboarding', () async {
    expect(await getIsFirstTimeSetting(), isTrue);
  });

  test('saved first-time preference is preserved', () async {
    for (final isFirstTime in [true, false]) {
      SharedPreferences.setMockInitialValues({
        SettingsKeys.isFirstTime.toString(): isFirstTime,
      });
      expect(await getIsFirstTimeSetting(), isFirstTime);
    }
  });

  testWidgets('startup routes both preference values without a cast',
      (tester) async {
    await tester.pumpWidget(withAppProviders(MaterialApp(home: NHomePage())));
    await tester.pumpAndSettle();
    final builder = tester.widget<FutureBuilder<bool>>(
      find.byType(FutureBuilder<bool>),
    );
    final context = tester.element(find.byType(NHomePage));

    expect(
      builder.builder(
          context,
          const AsyncSnapshot.withData(
            ConnectionState.done,
            true,
          )),
      isA<KeyboardMessagePage>(),
    );
    expect(
      builder.builder(
          context,
          const AsyncSnapshot.withData(
            ConnectionState.done,
            false,
          )),
      isA<MainMenu>(),
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('startup keeps the same future across rebuilds', (tester) async {
    await tester.pumpWidget(withAppProviders(MaterialApp(home: NHomePage())));
    await tester.pumpAndSettle();
    final initialFuture = tester
        .widget<FutureBuilder<bool>>(find.byType(FutureBuilder<bool>))
        .future;
    tester.element(find.byType(NHomePage)).markNeedsBuild();
    await tester.pump();
    expect(
      tester
          .widget<FutureBuilder<bool>>(find.byType(FutureBuilder<bool>))
          .future,
      same(initialFuture),
    );
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('preference failure is reported and can be retried',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      SettingsKeys.isFirstTime.toString(): 'invalid',
    });
    // The translations are big enough to be decoded in an isolate, which only
    // real time waits for.
    await tester.runAsync(() async {
      await tester.pumpWidget(
          NavikaApp(showAds: false, configService: FixedConfigService()));
      for (var i = 0;
          i < 100 && find.byType(NHomePage).evaluate().isEmpty;
          i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pumpAndSettle();

    expect(tester.takeException(), isA<TypeError>());
    expect(
      find.text('Unable to load your settings. Please try again.'),
      findsOneWidget,
    );
    expect(find.byType(KeyboardMessagePage), findsNothing);
    expect(find.byType(MainMenu), findsNothing);

    SharedPreferences.setMockInitialValues({});
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardMessagePage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
