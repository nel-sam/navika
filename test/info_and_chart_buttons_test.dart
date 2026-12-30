import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_chart.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_chart.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_drill.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The info button is about the question on screen; the button row opens the
/// general guide.
void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Cyrillic: the sentence is only in the info button\'s chart',
      (tester) async {
    await _open(tester, const CyrillicDrill());

    await tester.tap(find.byType(ExerciseChartButton));
    await tester.pumpAndSettle();
    expect(_chart(tester).cyrillicString, isEmpty);

    Navigator.of(tester.element(find.byType(CyrillicChart))).pop();
    await tester.pumpAndSettle();
    await _openInfoLink(tester, 'Alphabet chart');
    expect(_chart(tester).cyrillicString, isNotEmpty);
  });

  testWidgets('verbs: the chart is only in the info button', (tester) async {
    await _open(tester, const VerbDrill(tense: VerbTenses.Present));
    expect(find.byType(ExerciseChartButton), findsNothing);

    await _openInfoLink(tester, 'Verb chart');
    expect(find.byType(VerbChart), findsOneWidget);
  });
}

CyrillicChart _chart(WidgetTester tester) =>
    tester.widget(find.byType(CyrillicChart));

Future<void> _openInfoLink(WidgetTester tester, String link) async {
  await tester.tap(find.byType(ExerciseHeaderInfoButton));
  await tester.pumpAndSettle();
  // Last, as the button row can have the same label.
  await tester.tap(find.text(link).last);
  await tester.pumpAndSettle();
}

Future<void> _open(WidgetTester tester, Widget drill) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: navikaLightTheme,
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', 'US')],
      home: drill,
    ),
  );
  await tester.pumpAndSettle();
}
