import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/words/case_words.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/utilities/alphabetical.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/menus/cases_menu.dart';
import 'package:navika/widgets/shared/nav_pill_button.dart';
import 'package:navika/widgets/shared/nav_section_header.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'utilities/load_roboto.dart';

/// How many words of [type] the bank in [file] holds.
int _bankSize(String file, String type) =>
    RegExp('static final ($type )?\\w+ =')
        .allMatches(File('lib/lang_data/words/$file').readAsStringSync())
        .length;

void main() {
  WidgetController.hitTestWarningShouldBeFatal = true;
  setUpAll(loadRoboto);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    CaseDrill.debugMethods = {AnswerMethod.type};
  });
  tearDown(() => CaseDrill.debugMethods = null);

  test('lists every word of the word banks', () {
    expect(
      CaseWord.nouns,
      hasLength(_bankSize('nouns.dart', 'Noun') +
          _bankSize('ijekavian/nouns_ijekavian.dart', 'Noun')),
    );
    expect(
      CaseWord.adjectives,
      hasLength(_bankSize('adjectives.dart', 'Adjective') +
          _bankSize('ijekavian/adjectives_ijekavian.dart', 'Adjective')),
    );
    expect(
      [...CaseWord.possessives, ...CaseWord.demonstratives],
      hasLength(_bankSize('possessive-pronouns.dart', 'Adjective') +
          _bankSize('demonstrative_pronouns.dart', 'Adjective')),
    );
  });

  for (final dialect in DialectType.values) {
    test('every noun in a blank can be chosen in $dialect', () {
      final pool = allWordsPool(dialect: dialect, isPremium: true);
      final practiced = <Object>{
        for (final combo in pool)
          for (final part in combo.sentenceParts)
            if (part.isCorrectable && part.actualObject != null)
              part.actualObject as Object,
      };
      for (final noun in practiced.whereType<Noun>()) {
        final words = CaseWord.nouns.where((word) => word.matches(noun));
        expect(words, hasLength(1), reason: noun.dictionary);
        expect(words.single.dictionary(dialect, practiced), isNotNull,
            reason: noun.dictionary);
      }
    });

    test('every word has a sentence in $dialect', () {
      final pool = allWordsPool(dialect: dialect, isPremium: true);
      for (final word in CaseWord.all) {
        final name = word.dictionary(dialect, {});
        if (name == null) continue;
        expect(sentencesWith([word], pool), isNotEmpty, reason: name);
      }
    });

    test('every sentence is translated in $dialect', () {
      final pool = allWordsPool(dialect: dialect, isPremium: true);
      for (final language in ['en_US', 'es_MX']) {
        final strings = jsonDecode(
          File('lib/i18n/$language.json').readAsStringSync(),
        ) as Map<String, dynamic>;
        // Without a loaded language, N.t returns the key.
        for (final combo in pool) {
          expect(strings, contains(combo.translation));
        }
      }
    });

    test('chosen words have answers in $dialect', () {
      final pool = allWordsPool(dialect: dialect, isPremium: true);
      for (final combo in sentencesWith(CaseWord.all, pool)) {
        final item = CaseDrillItem(combo);
        for (var blank = 0; blank < item.blankIndexes.length; blank++) {
          expect(item.part(blank).correctValues, isNotEmpty,
              reason: item.studyKey);
          expect(item.part(blank).correctValues, isNot(contains('')),
              reason: item.studyKey);
        }
      }
    });
  }

  test('finds only sentences with a blank for the word, in several cases', () {
    final pool = allWordsPool(dialect: DialectType.Serbia, isPremium: false);
    final covek = CaseWord.nouns.singleWhere(
        (word) => word.dictionary(DialectType.Serbia, {}) == 'čovek/ljudi');
    final sentences = sentencesWith([covek], pool);
    expect(
      sentences.map((combo) => combo.caseType).toSet(),
      containsAll([Cases.Nom, Cases.Gen, Cases.Dat, Cases.Aku, Cases.Ins]),
    );
    for (final combo in sentences) {
      expect(
        combo.sentenceParts.any(
            (part) => part.isCorrectable && covek.matches(part.actualObject)),
        isTrue,
      );
    }
    expect(sentencesWith([], pool), isEmpty);
  });

  test('accepts both njezin and njen', () {
    final njezina = allWordsPool(dialect: DialectType.Serbia, isPremium: false)
        .expand((combo) => combo.sentenceParts)
        .where((part) =>
            part.isCorrectable &&
            identical(part.actualObject, PossessivePronounBank.njezin));
    expect(njezina, isNotEmpty);
    for (final part in njezina) {
      expect(part.correctValues, contains(startsWith('njezin')));
      expect(part.correctValues, contains(startsWith('njen')));
    }
  });

  test('sorts by the local alphabet', () {
    expect(
      ['život', 'šest', 'ćevap', 'čaj', 'sto', 'cesta', 'zima', 'dug']
        ..sort(compareAlphabetically),
      ['cesta', 'čaj', 'ćevap', 'dug', 'sto', 'šest', 'zima', 'život'],
    );
  });

  for (final size in const [Size(320, 568), Size(440, 956)]) {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
      testWidgets('from the menu to a drill, $size, $locale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: navikaLightTheme,
            locale: locale,
            supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
            localizationsDelegates: [
              MapLocalization.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const CasesMenu(),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(locale.languageCode == 'en'
            ? 'Specific words'
            : 'Palabras específicas'));
        await tester.pumpAndSettle();

        NavPillButton start() =>
            tester.widget<NavPillButton>(find.byType(NavPillButton));
        expect(start().onPressed, isNull);

        final cesta = find.widgetWithText(FilterChip, 'cesta');
        await tester.ensureVisible(cesta);
        await tester.pumpAndSettle();
        await tester.tap(cesta);
        await tester.pumpAndSettle();
        // Collapsing hides the chips but keeps the choice.
        final nouns = find.widgetWithText(
          NavSectionHeader,
          locale.languageCode == 'en' ? 'Nouns' : 'Sustantivos',
        );
        await tester.ensureVisible(nouns);
        await tester.pumpAndSettle();
        await tester.tap(nouns);
        await tester.pumpAndSettle();
        expect(cesta, findsNothing);
        expect(start().onPressed, isNotNull);
        await tester.tap(nouns);
        await tester.pumpAndSettle();
        expect(tester.widget<FilterChip>(cesta).selected, isTrue);

        final onaj = find.widgetWithText(FilterChip, 'onaj');
        await tester.scrollUntilVisible(
          onaj,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(onaj);
        await tester.pumpAndSettle();
        expect(start().onPressed, isNotNull);

        await tester.tap(find.byType(NavPillButton));
        await tester.pumpAndSettle();
        expect(find.byType(CaseDrill), findsOneWidget);
        expect(find.byType(TextField), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
