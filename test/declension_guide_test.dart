import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/lang_data/gender_guide_content.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_hero.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';

import 'utilities/load_roboto.dart';

Widget _app(
  Widget home, {
  ThemeData? theme,
  Locale locale = const Locale('en', 'US'),
}) =>
    MaterialApp(
      theme: theme ?? navikaLightTheme,
      locale: locale,
      supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: home,
    );

/// The case name on the hero card.
String _heroCase(WidgetTester tester) =>
    tester.widget<DeclensionHero>(find.byType(DeclensionHero)).info.name;

void main() {
  setUpAll(loadRoboto);

  group('content', () {
    for (final file in ['en_US', 'es_MX']) {
      test('every key is in $file', () {
        final strings = jsonDecode(
          File('lib/i18n/$file.json').readAsStringSync(),
        ) as Map<String, dynamic>;
        final missing = <String>{};
        void check(String key) {
          if (!strings.containsKey(key)) missing.add(key);
        }

        ['genderGuideTitle', 'genderGuideIntro', 'genderGuideTip']
            .forEach(check);
        for (final dialect in DialectType.values) {
          for (final gender in GenderGuideContent.of(dialect)) {
            check(gender.nameKey);
            check(gender.ruleKey);
            if (gender.exceptionKey != null) check(gender.exceptionKey!);
            for (final example in [...gender.examples, ...gender.exceptions]) {
              check(example.translationKey);
            }
          }
          for (final caseType in DeclensionGuideContent.order) {
            final content = DeclensionGuideContent.of(caseType, dialect);
            check(content.introKey);
            content.examples.forEach((e) => check('guideEx_${e.translation}'));
            content.table.notes.forEach(check);
            final legend = content.table.sameAs?.legend;
            if (legend != null) check(legend);
            final note = content.pronounNote;
            if (note != null) check(note);
            for (final pronoun in content.pronouns) {
              for (final line in pronoun.lines) {
                if (line.form != null) check(line.form!);
              }
            }
          }
        }
        expect(missing, isEmpty);
      });
    }

    test('cells close their brackets and mark only existing notes', () {
      for (final dialect in DialectType.values) {
        for (final caseType in DeclensionGuideContent.order) {
          final table = DeclensionGuideContent.of(caseType, dialect).table;
          final marks = <int>{};
          for (final cell in table.cells) {
            expect(
              RegExp(r'^([^\[\]]*\[[^\[\]]+\])*[^\[\]]*$').hasMatch(cell.text),
              isTrue,
              reason: cell.text,
            );
            final stars = RegExp(r'\*+').firstMatch(cell.text);
            if (stars != null) marks.add(stars.group(0)!.length);
          }
          // Every note is pointed to, and every mark has a note.
          expect(
            marks,
            {for (var i = 1; i <= table.notes.length; i++) i},
            reason: '$caseType',
          );
          final tags = table.cells.map((cell) => cell.tag);
          expect(
            table.sameAs != null,
            tags.contains(DeclensionCellTag.sameAsCase),
            reason: '$caseType',
          );
        }
      }
    });

    test('Serbian sentences are ekavian', () {
      for (final caseType in DeclensionGuideContent.order) {
        final content = DeclensionGuideContent.of(caseType, DialectType.Serbia);
        final text = [
          ...content.examples.map((e) => e.text),
          ...content.table.cells.map((c) => c.text),
          for (final p in content.pronouns) ...p.lines.map((l) => l.text),
        ].join(' ');
        expect(
          // Comparatives like "ukusnije" end in -ije in every dialect.
          RegExp(r'(?<!ukusn)ije|Tko|kavu|žlic|juh', caseSensitive: false)
              .allMatches(text)
              .map((m) => m.group(0)),
          isEmpty,
          reason: '$caseType: $text',
        );
      }
    });
  });

  testWidgets('the footer and the chips move between cases', (tester) async {
    await tester.pumpWidget(
      _app(const DeclensionGuide(dialect: DialectType.Bosnia)),
    );
    await tester.pumpAndSettle();
    expect(_heroCase(tester), 'Nominativ');
    expect(find.bySemanticsLabel('Previous: Nominativ'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Next: Genitiv'));
    await tester.pumpAndSettle();
    expect(_heroCase(tester), 'Genitiv');

    await tester.tap(find.bySemanticsLabel('Previous: Nominativ'));
    await tester.pumpAndSettle();
    expect(_heroCase(tester), 'Nominativ');

    // The last chip starts off screen.
    final lokativ = find.text('Lokativ');
    await tester.ensureVisible(lokativ);
    await tester.pumpAndSettle();
    await tester.tap(lokativ);
    await tester.pumpAndSettle();
    expect(_heroCase(tester), 'Lokativ');
    expect(find.bySemanticsLabel(RegExp('^Next:')), findsNothing);
  });

  for (final (dialect, word) in [
    (DialectType.Serbia, 'moja devojka'),
    (DialectType.Croatia, 'moja djevojka'),
    (DialectType.Bosnia, 'moja djevojka'),
  ]) {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
      testWidgets(
          'the gender row opens the gender sheet, ${dialect.name}, $locale',
          (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(DeclensionGuide(dialect: dialect), locale: locale),
        );
        await tester.pumpAndSettle();

        final row = find.text('FEM');
        await tester.ensureVisible(row);
        await tester.pumpAndSettle();
        await tester.tap(row);
        await tester.pumpAndSettle();
        expect(find.text(word, findRichText: true), findsOneWidget);
        expect(tester.takeException(), isNull);

        final close = find.byType(FilledButton).last;
        await tester.ensureVisible(close);
        await tester.pumpAndSettle();
        await tester.tap(close);
        await tester.pumpAndSettle();
        expect(find.text(word, findRichText: true), findsNothing);
      });
    }
  }

  testWidgets('opens on the case it is given', (tester) async {
    await tester.pumpWidget(_app(
      const DeclensionGuide(
        startingCase: Cases.Ins,
        dialect: DialectType.Croatia,
      ),
    ));
    await tester.pumpAndSettle();
    expect(_heroCase(tester), 'Instrumental');
  });

  for (final (themeName, theme) in [
    ('light', navikaLightTheme),
    ('dark', navikaDarkTheme),
  ]) {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
      for (final dialect in DialectType.values) {
        testWidgets(
            'every case fits the smallest phone, '
            '$themeName, $locale, ${dialect.name}', (tester) async {
          tester.view.physicalSize = const Size(320, 568);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          for (final caseType in DeclensionGuideContent.order) {
            await tester.pumpWidget(_app(
              DeclensionGuide(
                key: ValueKey(caseType),
                startingCase: caseType,
                dialect: dialect,
              ),
              theme: theme,
              locale: locale,
            ));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: '$caseType');
          }
        });
      }
    }
  }
}
