import 'package:flutter_test/flutter_test.dart';
import 'package:navika/lang_data/coach/coach_question_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

void main() {
  test('question ids are unique', () {
    expect(coachQuestionBank, hasLength(100));
    expect({for (final q in coachQuestionBank) q.id}, hasLength(100));
  });

  for (final dialect in DialectType.values) {
    test('every question is well formed in $dialect', () {
      final questions = [for (final q in coachQuestionBank) q.of(dialect)];
      expect({for (final q in questions) q.question}, hasLength(100));
      for (final q in questions) {
        expect(NChoiceQuestion.blank.allMatches(q.question), hasLength(1),
            reason: q.question);
        expect(q.choices.toSet(), hasLength(4), reason: q.question);
        expect(q.correctAnswerIndex, inInclusiveRange(0, 3),
            reason: q.question);
        expect(q.testedAbilities, isNotEmpty, reason: q.question);
        final filled = [
          q.question,
          ...q.choices,
        ].join();
        expect(filled, isNot(matches(RegExp(r'[{}|]'))), reason: q.question);
      }
    });
  }

  test('the right answer is not always in the same place', () {
    final places = <int, int>{};
    for (final q in coachQuestionBank) {
      places.update(q.correctIndex, (n) => n + 1, ifAbsent: () => 1);
    }
    expect(places, {0: 25, 1: 25, 2: 25, 3: 25});
  });

  test('words follow the dialect', () {
    String sentence(String id, DialectType dialect) {
      final q = coachQuestionBank.firstWhere((q) => q.id == id).of(dialect);
      return q.sentenceWith(q.correctAnswerIndex);
    }

    expect([
      for (final d in DialectType.values) sentence('q066', d)
    ], [
      'Čekam te ispred kazališta.',
      'Čekam te ispred pozorišta.',
      'Čekam te ispred pozorišta.',
    ]);
    expect([
      for (final d in DialectType.values) sentence('q032', d)
    ], [
      'Razgovaram s novim liječnikom.',
      'Razgovaram s novim ljekarom.',
      'Razgovaram s novim lekarom.',
    ]);
  });
}
