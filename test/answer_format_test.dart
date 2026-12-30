import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cases/answer_notes.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/cases/word_forms.dart';

const _seeds = 8;

/// Every case and counting sentence of [dialect], once.
List<PANCombo> _pool(DialectType dialect) => {
      for (final combo in [
        ...allWordsPool(dialect: dialect, isPremium: true),
        ...countingDrillPool(dialect: dialect),
      ])
        CaseDrillItem(combo).studyKey: combo,
    }.values.toList();

/// The formats [method] builds for every sentence it suits.
Iterable<(CaseDrillItem, AnswerFormat)> _formats(
  AnswerMethod method,
  DialectType dialect,
) sync* {
  for (final combo in _pool(dialect)) {
    final item = CaseDrillItem(combo);
    for (var seed = 0; seed < _seeds; seed++) {
      final format =
          pickAnswerFormat(item, methods: {method}, random: Random(seed));
      if (format is! TypeFormat) yield (item, format);
    }
  }
}

bool _isRight(CaseDrillItem item, List<String> forms) => [
      for (final (blank, form) in forms.indexed)
        rightForms(item, item.part(blank)).contains(form),
    ].every((isRight) => isRight);

void main() {
  for (final dialect in DialectType.values) {
    test('words to choose have one right option of four in $dialect', () {
      final sentences = <String>{};
      for (final (item, format) in _formats(AnswerMethod.chooseWord, dialect)) {
        format as ChooseFormat;
        sentences.add(item.studyKey);
        final reason = '${item.studyKey}: '
            '${format.options.map((option) => option.label).join(', ')}';
        expect(format.options, hasLength(4), reason: reason);
        expect(format.options.map((o) => o.label).toSet(), hasLength(4),
            reason: reason);
        for (final option in format.options) {
          expect(option.forms, isNot(contains('')), reason: reason);
          expect(_isRight(item, option.forms), option.isCorrect,
              reason: reason);
        }
      }
      expect(sentences.length, greaterThan(250));
    });

    test('endings to choose have one empty pill of five in $dialect', () {
      final sentences = <String>{};
      for (final (item, format)
          in _formats(AnswerMethod.chooseEnding, dialect)) {
        format as ChooseFormat;
        sentences.add(item.studyKey);
        final reason = '${item.studyKey}: ${format.stem} '
            '${format.options.map((option) => option.label).join(', ')}';
        final labels = [for (final option in format.options) option.label];
        expect(labels.toSet(), hasLength(5), reason: reason);
        expect(labels.where((label) => label.isEmpty), hasLength(1),
            reason: reason);
        for (final option in format.options) {
          expect(option.forms[format.endingBlank!],
              '${format.stem}${option.label}');
          expect(_isRight(item, option.forms), option.isCorrect,
              reason: reason);
        }
      }
      expect(sentences.length, greaterThan(100));
    });

    test('sentences to check are wrong about half the time in $dialect', () {
      var right = 0;
      var total = 0;
      var several = 0;
      for (final (item, format) in _formats(AnswerMethod.judge, dialect)) {
        format as JudgeFormat;
        total++;
        if (format.isCorrect) right++;
        if (format.wrongForms.length > 1) several++;
        for (final MapEntry(key: blank, value: wrong)
            in format.wrongForms.entries) {
          expect(
            rightForms(item, item.part(blank)),
            isNot(contains(wrong.form)),
            reason: item.studyKey,
          );
        }
      }
      expect(total, greaterThan(1000));
      expect(right / total, closeTo(0.5, 0.15));
      expect(several, greaterThan(0));
    });
  }

  test('an animate masculine object takes the genitive form', () {
    for (final dialect in DialectType.values) {
      for (final combo in _pool(dialect)) {
        final item = CaseDrillItem(combo);
        final noun = item.noun;
        if (noun == null ||
            noun.gender != Genders.Masculine ||
            !noun.isAnimate) {
          continue;
        }
        expect(noun.akuzativ.singular, noun.genitiv.singular,
            reason: noun.dictionary);
        for (var blank = 0; blank < item.blankIndexes.length; blank++) {
          final part = item.part(blank);
          final object = part.actualObject;
          if (combo.isPlural ||
              item.caseOf(part) != Cases.Aku ||
              object is! Adjective) {
            continue;
          }
          expect(object.genitiv!.masculine.singular,
              containsAll(part.correctValues),
              reason: item.studyKey);
        }
      }
    }
  });

  test('methods come up in roughly equal shares', () {
    final item = CaseDrillItem(
      _pool(DialectType.Croatia).firstWhere(
        (combo) => combo.sentenceParts.first.displayValue
            .startsWith('Idemo prema centru'),
      ),
    );
    final random = Random(1);
    final counts = <Type, int>{};
    for (var i = 0; i < 4000; i++) {
      final format = pickAnswerFormat(
        item,
        methods: {...AnswerMethod.values},
        random: random,
      );
      counts.update(format.runtimeType, (n) => n + 1, ifAbsent: () => 1);
    }
    expect(counts[TypeFormat], closeTo(1000, 150));
    // Whole words and endings.
    expect(counts[ChooseFormat], closeTo(2000, 200));
    expect(counts[JudgeFormat], closeTo(1000, 150));
  });

  test('notes name neighboring words as one phrase', () async {
    await MapLocalization.delegate.load(const Locale('en', 'US'));
    final item = CaseDrillItem(
      _pool(DialectType.Croatia).firstWhere(
        (combo) =>
            combo.sentenceParts.first.displayValue.startsWith('Ovo je soba'),
      ),
    );
    final note = judgeNote(item, JudgeFormat(const {}), script: (text) => text);
    expect(note, contains('moje sestre'));
  });

  for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')]) {
    test('every note is translated in $locale', () async {
      await MapLocalization.delegate.load(locale);
      String script(String text) => text;
      final notes = [
        for (final method in [AnswerMethod.chooseWord, AnswerMethod.judge])
          for (final (item, format) in _formats(method, DialectType.Croatia))
            if (format is JudgeFormat)
              judgeNote(item, format, script: script)
            else if (format is ChooseFormat)
              for (final option in format.options)
                if (!option.isCorrect)
                  chooseNote(item, format..picked = option, script: script),
      ];
      expect(notes, isNotEmpty);
      for (final note in notes) {
        expect(note, isNot(matches(RegExp(r'%s|note[A-Z]|caseName'))));
        expect('**'.allMatches(note).length.isEven, isTrue, reason: note);
      }
    });
  }

  test('counting options mix up gender and case', () {
    final item = CaseDrillItem(
      countingDrillPool(dialect: DialectType.Croatia).firstWhere(
        (combo) => combo.sentenceParts.first.displayValue == 'Zagreb je',
      ),
      keyPrefix: 'count',
    );
    final labels = <String>{};
    for (var seed = 0; seed < 100; seed++) {
      final format = pickAnswerFormat(
        item,
        methods: {AnswerMethod.chooseWord},
        random: Random(seed),
      ) as ChooseFormat;
      expect(format.correct.label, 'jedan grad');
      labels.addAll(format.options.map((option) => option.label));
    }
    expect(labels, containsAll(['jedna grad', 'jedno grad', 'jedan grada']));
  });

  test('prepositions have a gap per sentence and every translation', () {
    for (final language in ['en_US', 'es_MX']) {
      final strings =
          jsonDecode(File('lib/i18n/$language.json').readAsStringSync()) as Map;
      final keys = <String>{};
      for (final level in prepositionLevels) {
        expect(level.prepositions, hasLength(4));
        for (final preposition in level.prepositions) {
          expect(strings, contains(preposition.meaningKey));
          for (final (index, sentence) in preposition.sentences.indexed) {
            expect(keys.add(preposition.translationKey(index)), isTrue);
            expect(strings, contains(preposition.translationKey(index)));
            for (final dialect in DialectType.values) {
              expect(sentence.of(dialect).split('_'), hasLength(2));
            }
          }
        }
      }
    }
  });
}
