import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_drill.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/case_type_menu.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:navika/widgets/shared/keyboard_inset_above_footer.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'utilities/load_roboto.dart';

final _drills = <String, Widget Function()>{
  'case drill': () => const CaseDrill(
        caseType: Cases.Ins,
        exerciseType: ExerciseTypes.case_nouns,
        title: 'Instrumental',
      ),
  'counting drill': () => const CaseDrill.counting(title: 'Numbers'),
  'present drill': () => const VerbDrill(tense: VerbTenses.Present),
  'past drill': () => const VerbDrill(tense: VerbTenses.PastPerfect),
};

/// The verb chart is about the verb on screen, so the info button has it.
bool _hasChartButton(String drill) =>
    drill != 'present drill' && drill != 'past drill';

Matcher _chartButton(String drill) =>
    _hasChartButton(drill) ? findsOneWidget : findsNothing;

const _phones = {
  'small phone': (size: Size(320, 568), top: 20.0, bottom: 0.0, keys: 253.0),
  'iPhone SE': (size: Size(375, 667), top: 20.0, bottom: 0.0, keys: 260.0),
  'iPhone 18 Pro Max': (
    size: Size(440, 956),
    top: 62.0,
    bottom: 34.0,
    keys: 346.0,
  ),
};

const _locales = [Locale('en', 'US'), Locale('es', 'MX')];

typedef _Phone = ({Size size, double top, double bottom, double keys});

/// What iOS reports: the keyboard also takes over the bottom padding.
void _setKeyboard(WidgetTester tester, _Phone phone, double height) {
  tester.view.viewInsets = FakeViewPadding(bottom: height);
  tester.view.padding = FakeViewPadding(
    top: phone.top,
    bottom: height > phone.bottom ? 0 : phone.bottom - height,
  );
}

/// [home] in the app's layout, above a banner-sized footer.
Future<void> _pumpPage(
  WidgetTester tester,
  _Phone phone,
  Widget home, {
  Locale locale = const Locale('en', 'US'),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = phone.size;
  tester.view.viewPadding =
      FakeViewPadding(top: phone.top, bottom: phone.bottom);
  _setKeyboard(tester, phone, 0);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      theme: navikaLightTheme,
      locale: locale,
      supportedLocales: _locales,
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) => Column(
        children: [
          Expanded(child: KeyboardInsetAboveFooter(child: child!)),
          const SafeArea(
            top: false,
            child: SizedBox(width: 320, height: 50),
          ),
        ],
      ),
      home: home,
    ),
  );
  await tester.pumpAndSettle();
  _expectNoException(tester, 'before opening the keyboard');
}

/// Fails with the widget an overflow came from, not only its size.
void _expectNoException(WidgetTester tester, String reason) {
  final exception = tester.takeException();
  expect(
    exception,
    isNull,
    reason: exception is FlutterError
        ? '$reason\n${exception.toStringDeep()}'
        : reason,
  );
}

/// Focuses the first field and slides the keyboard up.
Future<void> _openKeyboard(WidgetTester tester, _Phone phone) async {
  await tester.ensureVisible(find.byType(TextField).first);
  await tester.tap(find.byType(TextField).first);
  for (var step = 1; step <= 8; step++) {
    _setKeyboard(tester, phone, phone.keys * step / 8);
    await tester.pump(const Duration(milliseconds: 30));
    _expectNoException(tester, 'opening $step');
  }
  await tester.pumpAndSettle();
  _expectNoException(tester, 'open');
}

Future<void> _closeKeyboard(WidgetTester tester, _Phone phone) async {
  FocusManager.instance.primaryFocus?.unfocus();
  for (var step = 7; step >= 0; step--) {
    _setKeyboard(tester, phone, phone.keys * step / 8);
    await tester.pump(const Duration(milliseconds: 30));
    _expectNoException(tester, 'closing $step');
  }
  await tester.pumpAndSettle();
  _expectNoException(tester, 'closed');
}

/// Fails unless the question, the input and the buttons are all on screen:
/// above the keyboard, not scrolled away, and not touching each other.
void _expectQuestionVisible(WidgetTester tester, _Phone phone) {
  final input = find.byType(NUniversalTextInput).first;
  final viewport = tester.getRect(
    find.ancestor(of: input, matching: find.byType(Scrollable)).first,
  );
  // No question fits whole above the keyboard of the smallest screen; the
  // input and the buttons still have to.
  final fitsQuestion = phone.size.height > 600;
  for (final finder in [
    if (fitsQuestion) find.byType(NavHeroCard),
    input,
  ]) {
    final rect = tester.getRect(finder);
    final reason = '$finder at $rect, visible part $viewport';
    expect(rect.top, greaterThanOrEqualTo(viewport.top - 0.5), reason: reason);
    expect(
      rect.bottom,
      lessThanOrEqualTo(viewport.bottom + 0.5),
      reason: reason,
    );
  }
  final actions = tester.getRect(find.byType(ExerciseActions));
  expect(actions.top - viewport.bottom, greaterThanOrEqualTo(8));
  expect(
    actions.bottom,
    lessThanOrEqualTo(phone.size.height - phone.keys),
  );
}

void main() {
  // A tap that misses its button would make a test pass without testing it.
  WidgetController.hitTestWarningShouldBeFatal = true;
  setUpAll(loadRoboto);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    CaseDrill.debugMethods = {AnswerMethod.type};
  });
  tearDown(() => CaseDrill.debugMethods = null);

  for (final MapEntry(key: phoneName, value: phone) in _phones.entries) {
    for (final MapEntry(key: name, value: drill) in _drills.entries) {
      for (final locale in _locales) {
        testWidgets('$name, $phoneName, $locale', (tester) async {
          await _pumpPage(tester, phone, drill(), locale: locale);
          expect(find.byType(ExerciseChartButton), _chartButton(name));

          await _openKeyboard(tester, phone);
          expect(find.byType(ExerciseChartButton), findsNothing);
          final input = find.byType(NUniversalTextInput).first;
          final keyboardTop = phone.size.height - phone.keys;
          expect(tester.getRect(input).bottom, lessThanOrEqualTo(keyboardTop));
          expect(
            tester.state<NUniversalTextInputState>(input).hasFocus,
            isTrue,
          );

          _expectQuestionVisible(tester, phone);

          // Typing the first letter, then the whole answer.
          final answer =
              tester.widget<NUniversalTextInput>(input).correctValues.first;
          for (final text in [answer.substring(0, 1), answer]) {
            await tester.enterText(find.byType(TextField).first, text);
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 300));
            _expectNoException(tester, 'typing');
          }

          await _closeKeyboard(tester, phone);
        });
      }

      testWidgets('$name, $phoneName, buttons while typing', (tester) async {
        await _pumpPage(tester, phone, drill());
        await _openKeyboard(tester, phone);

        await tester.tap(find.text('Hint').last);
        await tester.pump(const Duration(milliseconds: 300));
        _expectNoException(tester, 'hint');

        // The coach tip opens while the keyboard is still up.
        // A short screen has no room for its button while typing.
        final infoButton = find.byType(ExerciseHeaderInfoButton);
        if (phone.size.height < 700) {
          expect(infoButton, findsNothing);
          await _closeKeyboard(tester, phone);
        }
        await tester.tap(infoButton);
        await tester.pumpAndSettle();
        _expectNoException(tester, 'coach tip');
        final sheet = find.byType(NCoachTipSheet);
        expect(sheet, findsOneWidget);
        Navigator.of(tester.element(sheet)).pop();
        await tester.pumpAndSettle();

        // Round beside the chart button, which is back on a short screen.
        await tester.tap(
          find.byIcon(phone.size.height < 700 && _hasChartButton(name)
              ? Icons.skip_next_outlined
              : Icons.arrow_forward),
        );
        await tester.pump(const Duration(milliseconds: 100));
        _expectNoException(tester, 'next');
        await _closeKeyboard(tester, phone);
      });

      testWidgets('$name, $phoneName, tapping outside closes the keyboard',
          (tester) async {
        await _pumpPage(tester, phone, drill());
        await _openKeyboard(tester, phone);
        final input = find.byType(NUniversalTextInput).first;
        // The page margin, beside the question.
        await tester.tapAt(Offset(8, phone.top + 100));
        await tester.pump();
        expect(
          tester.state<NUniversalTextInputState>(input).hasFocus,
          isFalse,
        );
        await _closeKeyboard(tester, phone);
        expect(find.byType(ExerciseChartButton), _chartButton(name));
        expect(find.byType(ExerciseHeaderInfoButton), findsOneWidget);
      });
    }

    for (final info in CaseInfo.all) {
      testWidgets('${info.name} menu to its drill, $phoneName', (tester) async {
        await _pumpPage(tester, phone, CaseTypeMenu(info: info));
        await tester.ensureVisible(find.byType(ExerciseRowCard).first);
        await tester.tap(find.byType(ExerciseRowCard).first);
        await tester.pumpAndSettle();
        _expectNoException(tester, 'drill');
        await _openKeyboard(tester, phone);
        await _closeKeyboard(tester, phone);
      });
    }
  }
}
