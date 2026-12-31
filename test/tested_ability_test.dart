import 'package:flutter_test/flutter_test.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/lang_data/tested_ability.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/cyrillic/cyrillic_drill_item.dart';
import 'package:navika/state/prepositions/preposition_drill_item.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';

const _p = StudyResult.perfect;
const _h = StudyResult.hinted;
const _c = StudyResult.corrected;

void main() {
  final ids = {for (final ability in TestedAbility.values) ability.id};

  test('ids are unique and in the shape the API takes', () {
    expect(ids, hasLength(TestedAbility.values.length));
    // AbilityId in nrsdev-langapp-api.
    expect(ids, everyElement(matches(RegExp(r'^[a-z][a-z0-9_]{0,59}$'))));
  });

  group('verbs', () {
    VerbDrillItem item(VerbTenses tense) =>
        verbDrillPool(tense: tense, dialect: DialectType.Croatia).first;

    test('the present has one ability per person', () {
      final verb = item(VerbTenses.Present);
      verb.attempt.useHint(verb.forms[1].key);
      expect(verb.abilityResults, {
        'verb_present_1sg': _p,
        'verb_present_2sg': _h,
        'verb_present_3sg': _p,
        'verb_present_1pl': _p,
        'verb_present_2pl': _p,
        'verb_present_3pl': _p,
      });
    });

    test('the past has one ability per ending, with its worst result', () {
      final verb = item(VerbTenses.PastPerfect);
      final ona =
          verb.forms.firstWhere((form) => form.type == ConjPronounTypes.ona);
      verb.attempt.leaveField(
        (key: ona.key, value: 'x', correctValues: [ona.answer]),
      );
      expect(verb.abilityResults, {
        'verb_past_masculine_singular': _p,
        'verb_past_feminine_singular': _c,
        'verb_past_neuter_singular': _p,
        'verb_past_masculine_plural': _p,
        'verb_past_feminine_plural': _p,
        'verb_past_neuter_plural': _p,
      });
    });
  });

  group('cases', () {
    CaseDrillItem item(Cases caseType, ExerciseTypes type, String sentence) =>
        caseDrillPool(
          caseType: caseType,
          exerciseType: type,
          dialect: DialectType.Croatia,
          isPremium: true,
        )
            .map(CaseDrillItem.new)
            .firstWhere((item) => item.studyKey.contains(sentence));

    test('a word tests its kind and its number', () {
      final sentence = item(
        Cases.Aku,
        ExerciseTypes.case_nouns_and_adjectives,
        '[sretnu] [djevojku]',
      );
      sentence.attempt.useHint(sentence.answerField(1).key);
      expect(sentence.abilityResults, {
        'case_accusative_adjective': _p,
        'case_accusative_noun': _h,
        'case_accusative_singular': _h,
      });
    });

    test('a pronoun brings its own number', () {
      final sentence =
          item(Cases.Lok, ExerciseTypes.case_personal_pronouns, 'naginje');
      expect(sentence.abilityResults.keys,
          ['case_locative_pronoun', 'case_locative_plural']);
    });

    test('the number tag of a sentence matches its pronoun', () {
      for (final caseType in Cases.values
          .where((c) => c != Cases.Unspecified && c != Cases.All)) {
        for (final combo in caseDrillPool(
          caseType: caseType,
          exerciseType: ExerciseTypes.case_personal_pronouns,
          dialect: DialectType.Croatia,
          isPremium: true,
        )) {
          final item = CaseDrillItem(combo);
          expect(
            item.abilityResults.keys.any(
                (id) => id.endsWith(combo.isPlural ? 'plural' : 'singular')),
            isTrue,
            reason: item.studyKey,
          );
        }
      }
    });

    test('white cats are plural', () {
      final sentence = item(
          Cases.Aku, ExerciseTypes.case_nouns_and_adjectives, 'Želim kupiti');
      expect(sentence.abilityResults.keys, contains('case_accusative_plural'));
    });

    test('a mixed sentence uses the case of each word', () {
      final sentence = item(
        Cases.All,
        ExerciseTypes.unspecified,
        '[centru] [grada]',
      );
      expect(sentence.abilityResults.keys,
          ['case_dative_noun', 'case_genitive_noun']);
    });

    test('every blank of every sentence has an ability', () {
      for (final dialect in DialectType.values) {
        for (final caseType
            in Cases.values.where((c) => c != Cases.Unspecified)) {
          for (final type in ExerciseTypes.values) {
            for (final combo in caseDrillPool(
              caseType: caseType,
              exerciseType: type,
              dialect: dialect,
              isPremium: true,
            )) {
              final item = CaseDrillItem(combo);
              for (var b = 0; b < item.blankIndexes.length; b++) {
                expect(item.abilities(b), isNotEmpty, reason: item.studyKey);
              }
            }
          }
        }
      }
    });
  });

  test('counting depends on the number', () {
    final abilities = <int, String>{};
    for (final combo in countingDrillPool(dialect: DialectType.Serbia)) {
      final item =
          CaseDrillItem(combo, keyPrefix: CaseDrillItem.countingKeyPrefix);
      abilities[item.count ?? 0] = item.abilityResults.keys.single;
    }
    expect(abilities[1], 'counting_one');
    expect(abilities[2], 'counting_two_to_four');
    expect(abilities[5], 'counting_five_plus');
    expect(abilities.keys, isNot(contains(0)));
    expect(
        abilities.entries.where((e) => e.key >= 11 && e.key <= 14),
        everyElement(predicate(
            (MapEntry<int, String> e) => e.value == 'counting_five_plus')));
  });

  test('every preposition has its own ability', () {
    final prepositions = [
      for (final level in prepositionLevels) ...level.prepositions,
    ];
    expect({for (final p in prepositions) p.ability},
        hasLength(prepositions.length));

    final item = prepositionDrillPool(
      level: prepositionLevels.first,
      dialect: DialectType.Bosnia,
    ).first
      ..attempt.useHint('preposition');
    expect(item.abilityResults, {'preposition_${item.preposition.key}': _h});
  });

  test('a Cyrillic sentence gives one result', () {
    final item = CyrillicDrillItem(cyrillicWordBank.first, DialectType.Serbia);
    expect(item.abilityResults, {'cyrillic_writing': _p});
  });
}
