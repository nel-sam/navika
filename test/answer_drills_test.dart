import 'dart:ui' show SemanticsAction;

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cyrillic/cyrillic_drill_item.dart';
import 'package:navika/state/prepositions/preposition_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/exercises/case_drill/choose_answer.dart';
import 'package:navika/widgets/exercises/case_drill/judge_answer.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_hero_sentence.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_drill.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_list.dart';
import 'package:navika/widgets/menus/prepositions_menu.dart';
import 'package:navika/widgets/shared/answer_note.dart';
import 'package:navika/widgets/shared/choice_pill.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'utilities/load_roboto.dart';

const _english = Locale('en', 'US');
const _spanish = Locale('es', 'MX');

Future<void> _open(
  WidgetTester tester,
  Widget home, {
  Size size = const Size(402, 874),
  Locale locale = _english,
  ThemeData? theme,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: theme ?? navikaLightTheme,
      locale: locale,
      supportedLocales: const [_english, _spanish],
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

CaseDrill _caseDrill([StudyStore? store]) => CaseDrill(
      caseType: Cases.Gen,
      exerciseType: ExerciseTypes.case_nouns_and_adjectives,
      title: 'Genitiv',
      store: store,
    );

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// The Next button: round beside a chart button, or else with its label.
final _next = find.byWidgetPredicate(
  (widget) =>
      widget is Icon &&
      (widget.icon == Icons.arrow_forward ||
          widget.icon == Icons.skip_next_outlined),
);

/// Goes on to the first question of kind [T]: some sentences have none, and
/// are typed instead.
Future<void> _skipTo<T extends Widget>(WidgetTester tester) async {
  while (find.byType(T).evaluate().isEmpty) {
    await _tap(tester, _next);
  }
}

Finder _pill(ChoiceState state) => find.byWidgetPredicate(
    (widget) => widget is ChoicePill && widget.state == state);

ChooseFormat _choice(WidgetTester tester) =>
    tester.widget<ChooseAnswer>(find.byType(ChooseAnswer)).format;

Future<void> _choose(WidgetTester tester, {required bool right}) {
  final index =
      _choice(tester).options.indexWhere((option) => option.isCorrect == right);
  return _tap(tester, find.byType(ChoicePill).at(index));
}

/// The sentence of a preposition drill on screen.
PrepositionDrillItem _prepositionItem(
  WidgetTester tester,
  PrepositionLevel level,
) {
  final key = tester.widget<ChoicePill>(find.byType(ChoicePill).first).key
      as ValueKey<String>;
  return prepositionDrillPool(level: level, dialect: DialectType.Croatia)
      .firstWhere((item) => key.value.startsWith('${item.studyKey}:'));
}

CyrillicDrillItem _cyrillicItem(WidgetTester tester) =>
    tester.widget<CyrillicHeroSentence>(find.byType(CyrillicHeroSentence)).item;

void main() {
  WidgetController.hitTestWarningShouldBeFatal = true;
  setUpAll(loadRoboto);
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => CaseDrill.debugMethods = null);

  for (final method in [AnswerMethod.chooseWord, AnswerMethod.chooseEnding]) {
    testWidgets('${method.name}: a right answer opens the reward sheet',
        (tester) async {
      CaseDrill.debugMethods = {method};
      final store = await StudyStore.load();
      await _open(tester, _caseDrill(store));
      await _skipTo<ChooseAnswer>(tester);
      expect(_choice(tester).stem != null, method == AnswerMethod.chooseEnding);
      expect(find.byType(TextField), findsNothing);

      await _choose(tester, right: true);
      expect(_pill(ChoiceState.correct), findsOneWidget);
      expect(find.byType(AnswerNote), findsNothing);
      expect(find.byType(BottomSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('${method.name}: a wrong answer shows the right one and why',
        (tester) async {
      CaseDrill.debugMethods = {method};
      await _open(tester, _caseDrill());
      await _skipTo<ChooseAnswer>(tester);
      expect(find.byType(ExerciseChartButton), findsOneWidget);

      await _choose(tester, right: false);
      expect(_pill(ChoiceState.wrong), findsOneWidget);
      expect(_pill(ChoiceState.correct), findsOneWidget);
      expect(find.text("Not quite. Here's the right form:"), findsOneWidget);
      expect(find.byType(AnswerNote), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.byType(ExerciseChartButton), findsNothing);
      // One answer per question.
      expect(
        tester
            .widgetList<ChoicePill>(find.byType(ChoicePill))
            .every((pill) => pill.onTap == null),
        isTrue,
      );

      // The question keeps its answer for the session.
      final format = _choice(tester);
      await _tap(tester, _next);
      expect(_pill(ChoiceState.wrong), findsNothing);
      await _tap(tester, find.byTooltip('Previous'));
      expect(_choice(tester), same(format));
      expect(_pill(ChoiceState.wrong), findsOneWidget);
    });
  }

  testWidgets('a hint takes a wrong option away', (tester) async {
    CaseDrill.debugMethods = {AnswerMethod.chooseWord};
    await _open(tester, _caseDrill());
    await _skipTo<ChooseAnswer>(tester);
    for (var hints = 1; hints <= 3; hints++) {
      await _tap(tester, find.text('Hint'));
      expect(_pill(ChoiceState.dimmed), findsNWidgets(hints));
    }
    expect(
      tester.widget<ChoicePill>(_pill(ChoiceState.idle)).label,
      _choice(tester).correct.label,
    );
  });

  for (final isRight in [true, false]) {
    testWidgets('a sentence judged ${isRight ? 'right' : 'wrong'}',
        (tester) async {
      CaseDrill.debugMethods = {AnswerMethod.judge};
      await _open(tester, _caseDrill());
      await _skipTo<JudgeAnswer>(tester);
      expect(find.text('Hint'), findsNothing);

      final format =
          tester.widget<JudgeAnswer>(find.byType(JudgeAnswer)).format;
      final says = isRight == format.isCorrect;
      await _tap(tester, find.byType(ChoicePill).at(says ? 0 : 1));
      expect(format.gotItRight, isRight);
      expect(_pill(isRight ? ChoiceState.correct : ChoiceState.wrong),
          findsOneWidget);
      expect(_pill(ChoiceState.dimmed), findsOneWidget);
      expect(find.byType(AnswerNote), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('numbers are typed or chosen, never checked', (tester) async {
    CaseDrill.debugMethods = {AnswerMethod.chooseWord};
    await _open(tester, const CaseDrill.counting(title: 'Numbers'));
    expect(_choice(tester).options, hasLength(4));
    for (final option in _choice(tester).options) {
      expect(option.label, contains(' '));
    }
    await _choose(tester, right: false);
    expect(find.byType(AnswerNote), findsOneWidget);
  });

  testWidgets('a wrong preposition explains both', (tester) async {
    final level = prepositionLevels.first;
    final store = await StudyStore.load();
    await _open(tester, PrepositionDrill(level: level, store: store));
    final item = _prepositionItem(tester, level);
    final wrong = level.prepositions.firstWhere((p) => p != item.preposition);

    await _tap(
      tester,
      find.byKey(ValueKey('${item.studyKey}:${wrong.key}')),
    );
    expect(_pill(ChoiceState.wrong), findsOneWidget);
    expect(_pill(ChoiceState.correct), findsOneWidget);
    expect(_pill(ChoiceState.dimmed), findsNWidgets(2));
    expect(find.byType(ExerciseChartButton), findsNothing);
    final note = tester.widget<AnswerNote>(find.byType(AnswerNote)).text;
    expect(note, contains(item.answer));
    expect(note, contains(wrong.text.of(DialectType.Croatia)));
    expect(store.completedPracticeCount(item.studyKey), 0);
  });

  testWidgets('a right preposition counts toward mastery', (tester) async {
    final level = prepositionLevels.last;
    final store = await StudyStore.load();
    await _open(tester, PrepositionDrill(level: level, store: store));
    final item = _prepositionItem(tester, level);
    await _tap(
      tester,
      find.byKey(ValueKey('${item.studyKey}:${item.preposition.key}')),
    );
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(store.completedPracticeCount(item.studyKey), 1);
  });

  testWidgets('Cyrillic is written letter by letter', (tester) async {
    await _open(tester, const CyrillicDrill());
    final item = _cyrillicItem(tester);
    expect(find.byType(ChoicePill), findsNWidgets(6));
    expect(find.byType(ExerciseChartButton), findsOneWidget);

    final next = item.next!;
    final wrong = item.options.firstWhere((o) => o != next.cyrillic);
    await _tap(tester, find.widgetWithText(ChoicePill, wrong));
    expect(_pill(ChoiceState.wrong), findsOneWidget);
    expect(item.next, next);
    expect(find.byType(AnswerNote), findsOneWidget);
    expect(find.byType(ExerciseChartButton), findsNothing);

    while (!item.isDone) {
      await _tap(
        tester,
        find.widgetWithText(ChoicePill, item.next!.cyrillic),
      );
    }
    expect(find.byType(ChoicePill), findsNothing);
    expect(item.written, item.cyrillic);
    expect(item.attempt.completionHandled, isTrue);
    expect(item.attempt.countsTowardMastery, isFalse);
    expect(tester.takeException(), isNull);

    await _tap(tester, _next);
    expect(_cyrillicItem(tester), isNot(same(item)));
  });

  testWidgets('screen readers hear the options and how they went',
      (tester) async {
    final semantics = tester.ensureSemantics();
    CaseDrill.debugMethods = {AnswerMethod.chooseEnding};
    await _open(tester, _caseDrill());
    await _skipTo<ChooseAnswer>(tester);

    final noChange = find.bySemanticsLabel('No change');
    expect(noChange, findsOneWidget);
    final word = _choice(tester).options.firstWhere((o) => o.label.isNotEmpty);
    final pill = tester
        .getSemantics(find.widgetWithText(ChoicePill, '–${word.label}'))
        .getSemanticsData();
    expect(pill.attributedLabel.attributes, isNotEmpty);
    expect(pill.hasAction(SemanticsAction.tap), isTrue);

    await _choose(tester, right: false);
    expect(tester.getSemantics(_pill(ChoiceState.correct)).value, 'Correct');
    expect(tester.getSemantics(_pill(ChoiceState.wrong)).value,
        'Your answer, wrong');
    semantics.dispose();
  });

  // Every kind of question, unanswered and answered wrong, on the smallest
  // phone and with large text.
  for (final locale in [_english, _spanish]) {
    for (final (name, size, scale) in const [
      ('a small phone', Size(320, 568), 1.0),
      ('large text', Size(390, 844), 1.6),
    ]) {
      testWidgets('nothing overflows on $name, $locale', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final theme = scale == 1 ? navikaLightTheme : navikaDarkTheme;
        Future<void> open(Widget home) =>
            _open(tester, home, size: size, locale: locale, theme: theme);

        for (final method in AnswerMethod.values.skip(1)) {
          CaseDrill.debugMethods = {method};
          for (final isCounting in [false, true]) {
            if (isCounting && method != AnswerMethod.chooseWord) continue;
            await open(isCounting
                ? const CaseDrill.counting(title: 'Brojevi')
                : const CaseDrill(
                    caseType: Cases.All,
                    exerciseType: ExerciseTypes.unspecified,
                    title: 'Svi padeži',
                  ));
            if (method == AnswerMethod.judge) {
              await _skipTo<JudgeAnswer>(tester);
            } else {
              await _skipTo<ChooseAnswer>(tester);
            }
            expect(tester.takeException(), isNull, reason: method.name);
            for (final pill in tester.renderObjectList<RenderBox>(
              find.byType(ChoicePill),
            )) {
              expect(pill.size.shortestSide, greaterThanOrEqualTo(46));
            }
            if (method == AnswerMethod.judge) {
              await _tap(tester, find.byType(ChoicePill).last);
            } else {
              await _choose(tester, right: false);
            }
            expect(tester.takeException(), isNull, reason: method.name);
          }
        }
        for (final level in prepositionLevels) {
          await open(PrepositionDrill(level: level));
          final item = _prepositionItem(tester, level);
          final wrong =
              level.prepositions.firstWhere((p) => p != item.preposition);
          await _tap(
            tester,
            find.byKey(ValueKey('${item.studyKey}:${wrong.key}')),
          );
          expect(tester.takeException(), isNull, reason: level.id);
        }
        await open(const CyrillicDrill());
        final next = _cyrillicItem(tester).next!.cyrillic;
        await _tap(
          tester,
          find
              .byWidgetPredicate(
                (widget) => widget is ChoicePill && widget.label != next,
              )
              .first,
        );
        expect(tester.takeException(), isNull);
        for (final page in const <Widget>[
          PrepositionsMenu(),
          PrepositionList(dialect: DialectType.Croatia),
        ]) {
          await open(page);
          expect(tester.takeException(), isNull, reason: '$page');
        }
      });
    }
  }
}
