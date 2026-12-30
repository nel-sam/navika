import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/menus/cards/exercise_row_card.dart';
import 'package:navika/widgets/menus/cards/hero_menu_card.dart';
import 'package:navika/widgets/menus/cards/tile_menu_card.dart';
import 'package:navika/widgets/menus/cards/wide_menu_card.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

import 'app.dart';
import 'keyboard.dart';

/// Every drill with an answer input, and how to open it from the main menu.
final drills = <String, Future<void> Function(WidgetTester tester)>{
  'case drill': (tester) async {
    await tapAndSettle(tester, find.byType(HeroMenuCard));
    final instrumental = find.text('Instrumental');
    // Further down a list that builds its rows as it scrolls.
    await tester.scrollUntilVisible(
      instrumental,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tapAndSettle(tester, instrumental);
    await _openExercise(tester, N.t('nouns'));
  },
  'counting drill': (tester) async {
    await _openTile(tester, N.t('numbers'));
    await _openExercise(tester, N.t('counting'));
  },
  'present drill': (tester) async {
    await _openTile(tester, N.t('verbs'));
    await _openExercise(tester, N.t('presentTense'));
  },
  'past drill': (tester) async {
    await _openTile(tester, N.t('verbs'));
    await _openExercise(tester, N.t('pastTense'));
  },
  'cyrillic drill': (tester) async {
    await tapAndSettle(
      tester,
      find.widgetWithText(WideMenuCard, N.t('cyrillic')),
    );
    await pumpUntilFound(tester, find.byType(NUniversalTextInput));
  },
};

Future<void> _openTile(WidgetTester tester, String title) =>
    tapAndSettle(tester, find.widgetWithText(TileMenuCard, title));

Future<void> _openExercise(WidgetTester tester, String title) async {
  final card = find.widgetWithText(ExerciseRowCard, title);
  await pumpUntilFound(tester, card);
  await tapAndSettle(tester, card);
  await pumpUntilFound(tester, find.byType(NUniversalTextInput));
}

/// The [index]th answer input on screen.
Finder answerInput([int index = 0]) =>
    find.byType(NUniversalTextInput).at(index);

bool inputHasFocus(WidgetTester tester, Finder input) =>
    tester.state<NUniversalTextInputState>(input).hasFocus;

/// Checks that what the learner answers, [input] and the buttons are all
/// visible above the open keyboard, and that the chart makes room for them.
void expectDrillAboveKeyboard(WidgetTester tester, Finder input) {
  expectAboveKeyboard(tester, find.byType(NavHeroCard));
  expectAboveKeyboard(tester, input);
  expectAboveKeyboard(tester, find.byType(ExerciseActions));
  expect(find.byType(ExerciseChartButton), findsNothing);
}

/// Types the answer of [input] one character at a time, checking that the
/// drill stays above the keyboard after each one but the last, which can open
/// the next input or the reward sheet.
Future<void> typeAnswer(WidgetTester tester, Finder input) async {
  final answer = tester.widget<NUniversalTextInput>(input).correctValues.first;
  final field = find.descendant(of: input, matching: find.byType(TextField));
  final characters = answer.runes.toList();
  for (var length = 1; length <= characters.length; length++) {
    await tester.enterText(
      field,
      String.fromCharCodes(characters.take(length)),
    );
    await pause(tester);
    if (length < characters.length) expectDrillAboveKeyboard(tester, input);
  }
  await settle(tester);
}
