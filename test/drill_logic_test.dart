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
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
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

    test('withCyrillic accepts both scripts', () {
      expect(withCyrillic(['kuća']), ['kuća', 'кућа']);
    });
  });

  group('StudyStore', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('masters an item after three perfect completions', () async {
      final store = await StudyStore.load();
      expect(store.statusFor('a'), StudyStatus.newItem);
      await store.markSeen('a');
      expect(store.statusFor('a'), StudyStatus.learning);
      for (var i = 0; i < 4; i++) {
        await store.recordCompletedPractice('a');
      }
      expect(store.completedPracticeCount('a'), StudyStore.masteryThreshold);
      expect(store.statusFor('a'), StudyStatus.mastered);
      expect(store.masteredCount(['a', 'b']), 1);
    });

    test('sessions put items being learned before new and mastered ones',
        () async {
      final store = await StudyStore.load();
      await store.markSeen('learning');
      for (var i = 0; i < 3; i++) {
        await store.recordCompletedPractice('mastered');
      }
      final session = store.session(
        ['mastered', 'new1', 'learning', 'new2'],
        (item) => item,
        size: 2,
      );
      expect(session, unorderedEquals(['learning', 'new1']));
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

    test('covers the Latin letters the typed Cyrillic spells', () {
      final item = CyrillicDrillItem(
        const CyrillicBankItem(serbian: 'Ljubav', translationKey: ''),
        DialectType.Serbia,
      );
      expect(item.coveredLatinLength, 0);
      item.input = 'љ';
      expect(item.coveredLatinLength, 2);
      item.input = 'љуб';
      expect(item.coveredLatinLength, 4);
      item.input = 'бу';
      expect(item.coveredLatinLength, 0);
      item.input = 'Љубав';
      expect(item.isSolved, isTrue);
    });
  });

  group('word bank', () {
    test('jedan and grad use the right masculine forms', () {
      final jedan = CardinalNumbersBank.jedan;
      expect(jedan.nominativ!.masculine.singular, ['jedan']);
      expect(jedan.nominativ!.masculine.plural, ['jedni']);
      expect(NounBankGeneral.grad.vokativ.plural, ['gradovi']);
    });
  });
}
