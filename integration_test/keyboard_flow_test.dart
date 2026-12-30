import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

import 'support/app.dart';
import 'support/drills.dart';
import 'support/keyboard.dart';

/// Every drill opened from the main menu and answered with the keyboard open,
/// on the simulator's own screen and laid out as on an iPhone SE.
///
/// The simulator can't display the iPhone SE layout, so those runs can't be
/// watched.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  for (final smallPhone in [false, true]) {
    final phone = smallPhone ? 'iPhone SE' : 'simulator screen';
    for (final MapEntry(key: name, value: open) in drills.entries) {
      testWidgets('$name, answering a question, $phone', (tester) async {
        await startApp(tester, smallPhone: smallPhone);
        await open(tester);
        await openKeyboardOn(tester, answerInput());
        expectDrillAboveKeyboard(tester, answerInput());

        // Solving an input moves the focus to the next one, until the last
        // opens the reward sheet.
        final sheet = find.byType(NExerciseRewardSheet);
        for (var answers = 0; sheet.evaluate().isEmpty; answers++) {
          expect(answers, lessThan(20), reason: 'the drill never completed');
          final active = _focusedInput(tester);
          expectDrillAboveKeyboard(tester, active);
          await typeAnswer(tester, active);
        }
        await hideKeyboard(tester);
        expect(sheet, findsOneWidget);
      });

      testWidgets('$name, every question fits, $phone', (tester) async {
        await startApp(tester, smallPhone: smallPhone);
        await open(tester);
        // Next on the last question closes the drill.
        var questions = 0;
        while (find.byType(NUniversalTextInput).evaluate().isNotEmpty) {
          expect(++questions, lessThanOrEqualTo(12));
          await openKeyboardOn(tester, answerInput());
          expectDrillAboveKeyboard(tester, answerInput());
          await tester.tap(find.byIcon(Icons.arrow_forward).last);
          await hideKeyboard(tester);
        }
        expect(questions, greaterThanOrEqualTo(10));
      });

      testWidgets('$name, tapping outside closes the keyboard, $phone',
          (tester) async {
        await startApp(tester, smallPhone: smallPhone);
        await open(tester);
        await openKeyboardOn(tester, answerInput());
        expect(inputHasFocus(tester, answerInput()), isTrue);

        await tester.tap(find.byType(NavHeroCard));
        await settle(tester);
        expect(inputHasFocus(tester, answerInput()), isFalse);
        await hideKeyboard(tester);
        expect(find.byType(ExerciseHeaderInfoButton), findsOneWidget);
      });
    }
  }
}

/// The input being typed in. A counting question shows two at once.
Finder _focusedInput(WidgetTester tester) {
  final count = find.byType(NUniversalTextInput).evaluate().length;
  for (var index = 0; index < count; index++) {
    if (inputHasFocus(tester, answerInput(index))) return answerInput(index);
  }
  fail('No input has focus with the keyboard open');
}
