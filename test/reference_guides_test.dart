import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_chart.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_list.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_chart.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/reference_guides/reference_guides_page.dart';
import 'package:navika/widgets/reference_guides/verb_reference_page.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';

import 'utilities/load_roboto.dart';

void main() {
  setUpAll(loadRoboto);

  testWidgets('every row opens its guide', (tester) async {
    await _open(tester, const ReferenceGuidesPage(dialect: DialectType.Serbia));
    for (final (title, page) in [
      ('Declension guide', DeclensionGuide),
      ('Verb charts', VerbReferencePage),
      ('Preposition list', PrepositionList),
      ('Number guide', NumberGuide),
      ('Alphabet chart', CyrillicChart),
    ]) {
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget);
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(page))).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('searching for a verb and opening its chart', (tester) async {
    await _open(tester, const VerbReferencePage(dialect: DialectType.Serbia));
    for (final query in ['видети', 'videti']) {
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
      expect(find.byType(NReferenceRowCard), findsOneWidget, reason: query);
    }

    await tester.tap(find.byType(NReferenceRowCard));
    await tester.pumpAndSettle();
    expect(tester.widget<VerbChart>(find.byType(VerbChart)).verb.infinitive,
        'videti');
    expect(tester.takeException(), isNull);
  });

  testWidgets('verbs follow the dialect, and clearing lists them again',
      (tester) async {
    await _open(tester, const VerbReferencePage(dialect: DialectType.Croatia));
    await tester.enterText(find.byType(TextField), 'videti');
    await tester.pumpAndSettle();
    expect(find.text('No verbs match your search.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(NReferenceRowCard), findsWidgets);
    await tester.enterText(find.byType(TextField), 'vidjeti');
    await tester.pumpAndSettle();
    expect(find.byType(NReferenceRowCard), findsOneWidget);
  });
}

/// On the smallest phone, where text is most likely not to fit.
Future<void> _open(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(320, 568);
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
      home: page,
    ),
  );
  await tester.pumpAndSettle();
}
