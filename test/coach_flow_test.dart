import 'dart:convert';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/coach/coach_question_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/widgets/coach/coach.dart';
import 'package:navika/widgets/menus/main_menu.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_session_progress.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';
import 'package:nrs_flutter_lib/coach/n_coach_question_page.dart';
import 'package:nrs_flutter_lib/coach/n_coach_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/with_app_providers.dart';
import 'utilities/load_roboto.dart';

void main() {
  setUpAll(loadRoboto);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  late List<Map<String, dynamic>> posted;

  NCoachService service([int Function()? status]) => NCoachService(
        app: 'navika',
        baseUrl: 'http://x',
        client: MockClient((request) async {
          posted.add(jsonDecode(request.body) as Map<String, dynamic>);
          return http.Response.bytes(
            utf8.encode(jsonEncode({'feedback': 'Vježbaj akuzativ.'})),
            status?.call() ?? 200,
          );
        }),
      );

  Future<void> open(
    WidgetTester tester,
    Widget home, {
    ThemeData? theme,
    Size size = const Size(390, 844),
    Locale locale = const Locale('en', 'US'),
  }) async {
    posted = [];
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      withAppProviders(
        MaterialApp(
          theme: theme ?? navikaLightTheme,
          locale: locale,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  NChoiceQuestion question(WidgetTester tester) => tester
      .widget<NCoachQuestionPage>(find.byType(NCoachQuestionPage))
      .question;

  /// Answers every question, the first one with "I don't know" and the rest
  /// right, up to the results.
  Future<List<NChoiceQuestion>> answerAll(
    WidgetTester tester, {
    String next = 'Next',
  }) async {
    await tap(tester, find.text(next));
    final asked = <NChoiceQuestion>[];
    while (find.byType(NCoachQuestionPage).evaluate().isNotEmpty) {
      final q = question(tester);
      final choice =
          asked.isEmpty ? q.choices.length - 1 : q.correctAnswerIndex;
      asked.add(q);
      await tester.ensureVisible(find.byType(ListTile).at(choice));
      await tap(tester, find.byType(ListTile).at(choice));
      expect(tester.takeException(), isNull);
      await tap(tester, find.text(next));
    }
    return asked;
  }

  for (final (dialect, code) in [
    (DialectType.Serbia, 'SR'),
    (DialectType.Croatia, 'HR'),
    (DialectType.Bosnia, 'BS'),
  ]) {
    testWidgets('asks in $code, sends the answers and shows the feedback',
        (tester) async {
      await open(tester, Coach(dialect: dialect, service: service()));
      expect(find.widgetWithText(NavPageHeader, 'Coach'), findsOneWidget);
      expect(find.text("Let's find your level"), findsOneWidget);

      final asked = await answerAll(tester);

      expect(asked.length, inInclusiveRange(7, 11));
      final sentences = {
        for (final q in coachQuestionBank) q.of(dialect).question,
      };
      expect(sentences, containsAll([for (final q in asked) q.question]));

      final body = posted.single;
      expect(body['App'], 'navika');
      expect(body['TargetLanguage'], code);
      expect(body['NativeLanguage'], 'EN');
      final results = (body['Results'] as List).cast<Map<String, dynamic>>();
      expect(results.first['GivenAnswer'], 'unknown');
      expect([for (final r in results) r['TestedAbilities']],
          [for (final q in asked) q.testedAbilities]);

      expect(find.text('Vježbaj akuzativ.'), findsOneWidget);
      expect(find.text('${asked.length - 1}'), findsOneWidget);
      expect(find.text('OUT OF ${asked.length}'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Next waits for an answer; answers survive going back',
      (tester) async {
    await open(
      tester,
      Coach(dialect: DialectType.Croatia, service: service()),
    );
    await tap(tester, find.text('Next'));
    final first = question(tester);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Next'))
          .onPressed,
      isNull,
    );
    expect(
      tester
          .widget<NavSessionProgress>(find.byType(NavSessionProgress))
          .currentIndex,
      0,
    );

    await tap(tester, find.byType(ListTile).at(1));
    await tap(tester, find.text('Next'));
    expect(question(tester).id, isNot(first.id));
    await tap(tester, find.byTooltip('Previous'));
    final page =
        tester.widget<NCoachQuestionPage>(find.byType(NCoachQuestionPage));
    expect(page.question.id, first.id);
    expect(page.selectedChoice, 1);
  });

  testWidgets('a failed request offers Retry, which sends again',
      (tester) async {
    var status = 500;
    await open(
      tester,
      Coach(dialect: DialectType.Croatia, service: service(() => status)),
    );
    await answerAll(tester);
    expect(find.text("We couldn't get your results"), findsOneWidget);

    status = 200;
    await tap(tester, find.text('Retry'));
    expect(posted, hasLength(2));
    expect(find.text('Vježbaj akuzativ.'), findsOneWidget);
  });

  testWidgets('rate limiting explains itself and hides Retry', (tester) async {
    await open(
      tester,
      Coach(dialect: DialectType.Croatia, service: service(() => 429)),
    );
    await answerAll(tester);
    expect(find.text("You've been busy! Please retry in a few minutes."),
        findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('fits a small phone in Spanish and dark mode', (tester) async {
    await open(
      tester,
      Coach(dialect: DialectType.Bosnia, service: service()),
      theme: navikaDarkTheme,
      size: const Size(320, 568),
      locale: const Locale('es', 'MX'),
    );
    expect(tester.takeException(), isNull);
    await answerAll(tester, next: 'Siguiente');
    expect(posted.single['NativeLanguage'], 'ES');
    expect(tester.takeException(), isNull);
  });

  testWidgets('the main menu opens it in the chosen dialect', (tester) async {
    SharedPreferences.setMockInitialValues(
        {SettingsKeys.dialectType.toString(): DialectType.Serbia.name});
    expect((await SettingsNotifier().getAllSettings()).dialectType,
        DialectType.Serbia);
    await open(tester, const MainMenu());

    await tap(tester, find.text('Coach'));

    expect(
        tester.widget<Coach>(find.byType(Coach)).dialect, DialectType.Serbia);
  });
}
