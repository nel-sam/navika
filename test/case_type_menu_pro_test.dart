import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/widgets/auth/pro_login_page.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/case_type_menu.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:nrs_flutter_lib/pro/n_pro_config.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_purchases.dart';
import 'support/with_app_providers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({
        SettingsKeys.isFirstTime.toString(): false,
        SettingsKeys.dialectType.toString(): DialectType.Croatia.name,
      }));
  tearDown(() => NProNotifier.instance = null);

  /// Pro through a store that has [entitlements], for a logged-out user.
  Future<void> startPro(Set<String> entitlements) async {
    final pro = NProNotifier(
      config: const NProConfig(appleApiKey: 'appl_x', googleApiKey: 'goog_x'),
      purchases: FakePurchases(entitlements),
    )..attach(NAuthNotifier());
    await pro.start();
    NProNotifier.instance = pro;
  }

  Future<void> pumpMenu(WidgetTester tester) async {
    await tester.pumpWidget(withAppProviders(MaterialApp(
      theme: navikaLightTheme,
      locale: const Locale('en', 'US'),
      supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: CaseTypeMenu(info: CaseInfo.of(Cases.Gen)),
    )));
    await tester.pumpAndSettle();
  }

  /// The row titled [title], scrolled into view: the list is lazy.
  Future<Finder> row(WidgetTester tester, String title) async {
    await tester.scrollUntilVisible(
      find.text(title),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    return find.ancestor(
      of: find.text(title),
      matching: find.byType(ExerciseRowCard),
    );
  }

  testWidgets('without Pro, nouns and adjectives are locked', (tester) async {
    await pumpMenu(tester);
    final locked = await row(tester, 'Nouns and adjectives');
    expect(tester.widget<ExerciseRowCard>(locked).isLocked, isTrue);
    expect(find.descendant(of: locked, matching: find.text('Pro')),
        findsOneWidget);
  });

  testWidgets('a locked row asks a logged-out user to log in for Pro',
      (tester) async {
    await startPro(const {});
    await pumpMenu(tester);
    final locked = await row(tester, 'Nouns and adjectives');
    await tester.ensureVisible(locked);
    await tester.pumpAndSettle();
    await tester.tap(locked, warnIfMissed: true);
    await tester.pumpAndSettle();
    expect(find.byType(ProLoginPage), findsOneWidget);
    expect(find.text('Upgrade to Pro'), findsOneWidget);
    expect(
        find.text("I'll create an account after buying Pro"), findsOneWidget);
  });

  testWidgets('Pro unlocks nouns and adjectives', (tester) async {
    await startPro(const {'pro'});
    await pumpMenu(tester);
    final unlocked = await row(tester, 'Nouns and adjectives');
    expect(tester.widget<ExerciseRowCard>(unlocked).isLocked, isFalse);
  });
}
