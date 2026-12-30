import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/lang_data/verbs.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/numbers.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/cyrillic/cyrillic_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/ending_span.dart';
import 'package:navika/widgets/exercises/case_drill/answer_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

PANCombo _combo() => PANCombo(
      caseType: Cases.Gen,
      gender: Genders.Masculine,
      isPlural: false,
      isAnimate: false,
      sentenceParts: [
        CaseSentencePart(displayValue: 'Pijem kavu bez'),
        CaseSentencePart(
          displayValue: 'šećer',
          isCorrectable: true,
          correctValues: ['šećera'],
        ),
      ],
    );

void main() {
  group('toCyrillic', () {
    test('converts letters and digraphs', () {
      expect(toCyrillic('šećer'), 'шећер');
      expect(toCyrillic('Ljubljana'), 'Љубљана');
      expect(toCyrillic('konj džep'), 'коњ џеп');
    });

    test('keeps the letters apart in words where they are two sounds', () {
      expect(toCyrillic('Injekcija i konj'), 'Инјекција и коњ');
      expect(toCyrillic('nadživjeti, konjugacija'), 'надживјети, конјугација');
      expect(toCyrillic('džep, odžak'), 'џеп, оџак');
    });

    test('withCyrillic accepts both scripts', () {
      expect(withCyrillic(['kuća']), ['kuća', 'кућа']);
      expect(withCyrillic(['kuća'], cyrillicFirst: true), ['кућа', 'kuća']);
    });
  });

  group('StudyStore', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test(
        'an item stays new until it has a result, then masters after three '
        'perfect completions', () async {
      final store = await StudyStore.load();
      expect(store.statusFor('a'), StudyStatus.newItem);
      await store.recordResult('a', StudyResult.hinted);
      expect(store.statusFor('a'), StudyStatus.learning);
      expect(store.completedPracticeCount('a'), 0);
      for (var i = 0; i < 4; i++) {
        await store.recordResult('a', StudyResult.perfect);
      }
      expect(store.completedPracticeCount('a'), StudyStore.masteryThreshold);
      expect(store.statusFor('a'), StudyStatus.mastered);
      expect(store.masteredCount(['a', 'b']), 1);
    });

    test('two imperfect results in a row drop a mastered item to 2 of 3',
        () async {
      final store = await StudyStore.load();
      for (var i = 0; i < 3; i++) {
        await store.recordResult('a', StudyResult.perfect);
      }
      await store.recordResult('a', StudyResult.hinted);
      expect(store.statusFor('a'), StudyStatus.mastered);
      await store.recordResult('a', StudyResult.corrected);
      expect(store.completedPracticeCount('a'), 2);
      expect(store.statusFor('a'), StudyStatus.learning);
    });

    test('saves results and the practice date', () async {
      final at = DateTime.utc(2026, 12, 1);
      final store = await StudyStore.load();
      await store.recordResult('a', StudyResult.perfect, at: at);
      await store.recordResult('a', StudyResult.corrected, at: at);

      final reloaded = await StudyStore.load();
      final progress = reloaded.progressOf('a');
      expect(
          progress.recentResults, [StudyResult.perfect, StudyResult.corrected]);
      expect(progress.lastPracticed, at);
      expect(progress.perfectCount, 1);
    });

    test('loads progress saved by older versions', () async {
      SharedPreferences.setMockInitialValues({
        'studyCompletionCounts': jsonEncode({'done': 3, 'half': 1}),
        'studySeenItems': ['seen'],
      });
      final store = await StudyStore.load();
      expect(store.statusFor('done'), StudyStatus.mastered);
      expect(store.statusFor('half'), StudyStatus.learning);
      expect(store.statusFor('seen'), StudyStatus.learning);
      expect(store.statusFor('other'), StudyStatus.newItem);
    });

    test('sessions mix learning, new and mastered items', () async {
      final store = await StudyStore.load();
      final items = [
        for (var i = 0; i < 10; i++) ...['n$i', 'l$i', 'm$i'],
      ];
      for (var i = 0; i < 10; i++) {
        await store.recordResult('l$i', StudyResult.hinted);
        for (var p = 0; p < 3; p++) {
          await store.recordResult('m$i', StudyResult.perfect);
        }
      }
      final session = store.session(items, (item) => item);
      int count(String prefix) =>
          session.where((item) => item.startsWith(prefix)).length;
      expect(session, hasLength(10));
      expect([count('l'), count('n'), count('m')], [6, 2, 2]);
      expect(session.first, startsWith('m'));
      expect(session.last, startsWith('m'));
    });

    test('explicit sessions include every item', () async {
      final store = await StudyStore.load();
      final items = [for (var i = 0; i < 23; i++) 'n$i'];
      expect(store.session(items, (item) => item, explicit: true), items);
    });
  });

  group('CaseDrillItem', () {
    test('finds the blanks and accepts Cyrillic answers', () {
      final item = CaseDrillItem(_combo());
      expect(item.blankIndexes, [1]);
      expect(item.isComplete, isFalse);
      item.setInput(0, 'шећера');
      expect(item.isComplete, isTrue);
      expect(item.studyKey, 'case:Gen:Pijem kavu bez [šećera]');
    });
  });

  group('VerbDrillItem', () {
    final verb = verbWordBankGeneral.first;

    test('present tense has six forms', () {
      final item = VerbDrillItem(verb: verb, tense: VerbTenses.Present);
      expect(item.forms.map((form) => form.answer),
          ['sam', 'si', 'je', 'smo', 'ste', 'su']);
      expect(item.activeFormKey, item.forms.first.key);
    });

    test('past tense has a form per gender', () {
      final item = VerbDrillItem(verb: verb, tense: VerbTenses.PastPerfect);
      expect(item.forms, hasLength(14));
      item.setInput(item.forms.first.key, 'bio');
      expect(item.solvedCount, 1);
      expect(item.nextUnsolved(item.forms.first.key), item.forms[1]);
    });
  });

  test('every case has its menu info', () {
    expect(CaseInfo.all.map((info) => info.caseType), [
      Cases.Nom,
      Cases.Gen,
      Cases.Dat,
      Cases.Aku,
      Cases.Vok,
      Cases.Lok,
      Cases.Ins,
    ]);
  });

  group('case drills', () {
    test('every blank has an answer and every sentence a translation', () {
      final translations = [
        for (final language in ['en_US', 'es_MX'])
          jsonDecode(File('lib/i18n/$language.json').readAsStringSync()) as Map,
      ];
      for (final dialect in DialectType.values) {
        for (final info in CaseInfo.all) {
          for (final exerciseType in info.exerciseTypes) {
            final pool = caseDrillPool(
              caseType: info.caseType,
              exerciseType: exerciseType,
              dialect: dialect,
              isPremium: true,
            );
            for (final combo in pool) {
              final item = CaseDrillItem(combo);
              for (var blank = 0; blank < item.blankIndexes.length; blank++) {
                expect(item.part(blank).correctValues, isNotEmpty);
                expect(item.part(blank).correctValues, isNot(contains('')),
                    reason: item.studyKey);
              }
              // Without a loaded language, N.t returns the key.
              for (final translation in translations) {
                expect(translation, contains(combo.translation));
              }
            }
          }
        }
      }
    });
  });

  group('counting drill', () {
    test('every sentence has blanks with a word to show', () {
      for (final dialect in [DialectType.Croatia, DialectType.Serbia]) {
        final pool = countingDrillPool(dialect: dialect);
        expect(pool, isNotEmpty);
        for (final combo in pool) {
          final item = CaseDrillItem(combo, keyPrefix: 'count');
          expect(item.studyKey, startsWith('count:'));
          for (var blank = 0; blank < item.blankIndexes.length; blank++) {
            expect(item.dictionary(blank), isNotEmpty,
                reason:
                    combo.sentenceParts.map((p) => p.displayValue).join(' '));
          }
        }
      }
    });
  });

  group('counting answers', () {
    for (final dialect in DialectType.values) {
      test('match the declension tables in $dialect', () {
        for (final combo in countingDrillPool(dialect: dialect)) {
          final item = CaseDrillItem(combo);
          final reason = item.studyKey;
          expect(item.count, isNotNull, reason: reason);
          expect(item.noun?.translationKey, isNotNull, reason: reason);
          expect(
            item.numberTagKey,
            switch (item.count!) {
              1 || 21 => 'singular',
              < 5 => isNull,
              _ => 'plural',
            },
            reason: reason,
          );
          expect(
            item.countingRuleKey,
            switch (item.count!) {
              1 || 21 => contains('single_thing'),
              < 5 => contains('2_to_4'),
              _ => contains('5_and_above'),
            },
            reason: reason,
          );

          for (var blank = 0; blank < item.blankIndexes.length; blank++) {
            final declension = WordDeclension.of(item, blank, dialect);
            final answer = item.part(blank).correctValues.first;
            if (declension == null) {
              // A number that never changes.
              expect(answer, item.dictionary(blank), reason: reason);
              continue;
            }
            final row = declension.rows.singleWhere(
              (row) => row.info.caseType == declension.usedCase,
            );
            expect(
              declension.usesPlural ? row.plural : row.singular,
              contains(answer.split(' ').last),
              reason: '$reason blank $blank',
            );
          }
        }
      });
    }

    test('nouns after 1 to 4 are singular, except after the teens', () {
      expect(
        [1, 2, 4, 5, 11, 12, 14, 20, 21, 24, 25]
            .where(CardinalNumbersBank.takesSingularNoun),
        [1, 2, 4, 21, 24],
      );
    });
  });

  test('both translations have the guide, noun and ordinal strings', () {
    final translations = [
      for (final name in ['en_US', 'es_MX'])
        jsonDecode(File('lib/i18n/$name.json').readAsStringSync())
            as Map<String, dynamic>,
    ];
    final dart = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .map((file) => file.readAsStringSync())
        .join('\n');
    final guideKeys = RegExp(r"translation: '(\w+)'\)")
        .allMatches(dart)
        .map((match) => 'guideEx_${match[1]}')
        .toSet();
    expect(guideKeys, hasLength(greaterThan(20)));
    final nounKeys = [
      for (final dialect in DialectType.values)
        for (final combo in countingDrillPool(dialect: dialect))
          CaseDrillItem(combo).noun!.translationKey!,
    ];
    for (final strings in translations) {
      for (final key in [
        ...guideKeys,
        for (final key in nounKeys) ...[key, '${key}_plural'],
        for (var number = 1; number <= 10; number++) 'ordinal_$number',
      ]) {
        expect(strings, contains(key));
      }
    }
  });

  test('sharedStem and endings', () {
    expect(sharedStem(['dam', 'daš', 'da', 'damo']), 'da');
    expect(sharedStem(['sam', 'je']), '');
    expect(sharedLength('grad', 'gradovi'), 4);
  });

  group('CyrillicDrillItem', () {
    test('every sentence converts fully in every dialect', () {
      final latinLetter = RegExp(r'[a-zA-ZčćđšžČĆĐŠŽ]');
      for (final sentence in cyrillicWordBank) {
        for (final dialect in DialectType.values) {
          final latin = sentence.latinFor(dialect);
          expect(toCyrillic(latin), isNot(contains(latinLetter)),
              reason: '$dialect: $latin');
        }
      }
    });

    test('dialects get their own spelling and words', () {
      final cevapi = cyrillicWordBank.firstWhere(
        (sentence) => sentence.translationKey.contains('cevapi'),
      );
      expect(cevapi.latinFor(DialectType.Serbia), startsWith('Gde '));
      expect(cevapi.latinFor(DialectType.Croatia), startsWith('Gdje '));
      expect(cevapi.latinFor(DialectType.Bosnia), startsWith('Gdje '));
      final kafa = cyrillicWordBank.firstWhere(
        (sentence) => sentence.translationKey == 'trans_cyr_kafa',
      );
      expect(kafa.latinFor(DialectType.Serbia), contains('kafu'));
      expect(kafa.latinFor(DialectType.Croatia), contains('kavu'));
      expect(kafa.latinFor(DialectType.Bosnia), contains('kahvu'));
    });

    test('is written letter by letter, digraphs in one step', () {
      final item = CyrillicDrillItem(
        const CyrillicBankItem(serbian: 'Ljubav, 2 dana.', translationKey: ''),
        DialectType.Serbia,
      );
      expect(item.next, (latin: 'Lj', cyrillic: 'Љ'));
      expect(item.options, hasLength(6));
      expect(item.options.where((o) => o == 'Љ'), hasLength(1));
      // Upper case follows the Latin.
      expect(item.options.every((o) => o == o.toUpperCase()), isTrue);

      for (final letter in 'Љубавдана'.split('')) {
        expect(item.isDone, isFalse);
        expect(item.pick(letter), isTrue);
      }
      expect(item.written, 'Љубав, 2 дана.');
      expect(item.isDone, isTrue);
      expect(item.options, isEmpty);
      expect(item.attempt.countsTowardMastery, isTrue);
      expect(item.digraphWord!.map((l) => l.latin).join(), 'Ljubav');
    });

    test('a wrong tap keeps the letter and the mastery', () {
      final item = CyrillicDrillItem(
        const CyrillicBankItem(serbian: 'čaj', translationKey: ''),
        DialectType.Serbia,
      );
      final options = item.options;
      expect(options, unorderedEquals(['ч', 'ћ', 'џ', 'ц', 'ш', 'ж']));
      expect(item.pick('ћ'), isFalse);
      expect(item.next!.latin, 'č');
      expect(item.options, same(options));
      expect(item.lastWrong, 'ћ');
      for (final letter in ['ч', 'а', 'ј']) {
        expect(item.pick(letter), isTrue);
      }
      expect(item.lastWrong, isNull);
      expect(item.attempt.countsTowardMastery, isFalse);
    });

    test('every letter has five other letters and an example', () {
      expect(confusableLetters, hasLength(30));
      expect(letterExamples, hasLength(30));
      for (final MapEntry(key: letter, value: others)
          in confusableLetters.entries) {
        expect(others.split('').toSet(), hasLength(5), reason: letter);
        expect(others, isNot(contains(letter)));
        expect(confusableLetters.keys, containsAll(others.split('')));
      }
      for (final MapEntry(key: letter, value: word) in letterExamples.entries) {
        expect(word, contains(letter));
        expect(confusableLetters.keys, contains(toCyrillic(letter)));
      }
    });
  });

  group('word bank', () {
    test('iznaći has its own forms, not those of izaći', () {
      final verb = verbWordBankGeneral
          .singleWhere((verb) => verb.infinitive == 'iznaći');
      for (final tense in [VerbTenses.Present, VerbTenses.PastPerfect]) {
        for (final form in VerbDrillItem(verb: verb, tense: tense).forms) {
          expect(form.answer, startsWith('izna'));
        }
      }
    });

    test('jedan and grad use the right masculine forms', () {
      final jedan = CardinalNumbersBank.jedan;
      expect(jedan.nominativ!.masculine.singular, ['jedan']);
      expect(jedan.nominativ!.masculine.plural, ['jedni']);
      expect(NounBankGeneral.grad.vokativ.plural, ['gradovi']);
    });
  });
}
