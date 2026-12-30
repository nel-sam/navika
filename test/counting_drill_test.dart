import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/widgets/exercises/case_drill/answer_page.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens a counting sentence in a window wide enough for the test font.
Future<StudyStore> _openDrill(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1400, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final store = await StudyStore.load();
  await tester.pumpWidget(
    MaterialApp(
      theme: navikaLightTheme,
      home: CaseDrill.counting(title: 'Numbers', store: store),
    ),
  );
  await tester.pumpAndSettle();
  return store;
}

NUniversalTextInput _input(WidgetTester tester, int index) =>
    tester.widget(find.byType(NUniversalTextInput).at(index));

void main() {
  setUp(() => CaseDrill.debugMethods = {AnswerMethod.type});
  tearDown(() => CaseDrill.debugMethods = null);

  testWidgets('a finished number moves the keyboard to the noun',
      (tester) async {
    await _openDrill(tester);
    expect(find.byType(NUniversalTextInput), findsNWidgets(2));

    await tester.enterText(
      find.byType(TextField).first,
      _input(tester, 0).correctValues.first,
    );
    await tester.pump();

    final noun = tester.state<NUniversalTextInputState>(
      find.byType(NUniversalTextInput).last,
    );
    expect(noun.hasFocus, isTrue);
    expect(_input(tester, 1).usedHint, isFalse);
  });

  testWidgets('opening the answer counts as a hint', (tester) async {
    await _openDrill(tester);

    await tester.tap(find.byTooltip('showAnswer').last);
    await tester.pumpAndSettle();
    expect(find.byType(AnswerPage), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(AnswerPage), findsNothing);
    expect(_input(tester, 0).usedHint, isTrue);
    expect(_input(tester, 1).usedHint, isTrue);
  });

  for (final cyrillic in [false, true]) {
    testWidgets('a hint fills in ${cyrillic ? 'Cyrillic' : 'Latin'}',
        (tester) async {
      await _openDrill(tester);
      if (cyrillic) {
        await tester.tap(find.byTooltip('cyrillicScript'));
        await tester.pumpAndSettle();
      }

      for (var index = 0; index < 2; index++) {
        tester
            .state<NUniversalTextInputState>(
                find.byType(NUniversalTextInput).at(index))
            .giveHint();
        await tester.pump();
        final letter = _input(tester, index).value;
        expect(letter, isNotEmpty);
        expect(RegExp(r'[\u0400-\u04FF]').hasMatch(letter), cyrillic,
            reason: 'field $index got "$letter"');
      }
    });
  }
}
