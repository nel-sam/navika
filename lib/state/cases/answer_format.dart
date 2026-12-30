import 'dart:math';

import 'package:navika/lang_data/case_info.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/personal_pronoun.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/cases/word_forms.dart';

/// How a question is answered. The app picks one per question at random.
enum AnswerMethod { type, chooseWord, chooseEnding, judge }

/// The answer method of one question, with its options and what the learner
/// picked. It stays with the question for the whole session.
sealed class AnswerFormat {}

class TypeFormat extends AnswerFormat {}

/// One pill: the form it puts in each blank.
class ChoiceOption {
  ChoiceOption({
    required this.label,
    required this.forms,
    required this.isCorrect,
    this.cases = const [],
  });

  final String label;

  /// The form for each blank, in order.
  final List<String> forms;
  final bool isCorrect;

  /// What a wrong option is, e.g. the dative and the locative singular.
  final List<({Cases caseType, bool isPlural})> cases;
}

class ChooseFormat extends AnswerFormat {
  ChooseFormat(this.options, {this.stem, this.endingBlank});

  final List<ChoiceOption> options;

  /// The part of the word that stays, when only its ending is chosen. The
  /// options' labels are the endings then, and one is empty.
  final String? stem;

  /// The blank whose ending is chosen; the others show their answer.
  final int? endingBlank;

  ChoiceOption? picked;

  /// Wrong options that hints took away.
  final Set<ChoiceOption> removed = {};

  ChoiceOption get correct => options.firstWhere((option) => option.isCorrect);
  bool get isAnswered => picked != null;

  /// The wrong options a hint can still take away.
  List<ChoiceOption> get removable => [
        for (final option in options)
          if (!option.isCorrect && !removed.contains(option)) option,
      ];
}

/// Is every form in the sentence right?
class JudgeFormat extends AnswerFormat {
  JudgeFormat(this.wrongForms);

  /// The wrong form shown in a blank, by blank; the others show the right one.
  final Map<int, ({String form, Cases caseType})> wrongForms;

  /// What the learner said: true for "Correct".
  bool? saidCorrect;

  bool get isCorrect => wrongForms.isEmpty;
  bool get isAnswered => saidCorrect != null;
  bool get gotItRight => saidCorrect == isCorrect;
}

/// Builds [item]'s format with one of [methods] that suits its sentence, each
/// as likely as the others.
AnswerFormat pickAnswerFormat(
  CaseDrillItem item, {
  required Set<AnswerMethod> methods,
  required Random random,
}) {
  for (final method in methods.toList()..shuffle(random)) {
    final format = switch (method) {
      AnswerMethod.type => TypeFormat(),
      AnswerMethod.chooseWord => item.count == null
          ? _chooseWord(item, random)
          : _chooseCounted(item, random),
      AnswerMethod.chooseEnding => _chooseEnding(item, random),
      AnswerMethod.judge => _judge(item, random),
    };
    if (format != null) return format;
  }
  return TypeFormat();
}

const _wordOptions = 4;
const _endingOptions = 5;

/// Whether the blanks follow each other, so one gap holds them all.
bool _oneGap(CaseDrillItem item) =>
    item.blankIndexes.last - item.blankIndexes.first ==
    item.blankIndexes.length - 1;

List<int> _blanks(CaseDrillItem item) =>
    [for (var blank = 0; blank < item.blankIndexes.length; blank++) blank];

/// Whether the case can be told apart from [wanted] in this sentence. After a
/// negation both the accusative and the genitive can be right, and in speech
/// the nominative often replaces the vocative.
bool _isClearlyWrong(CaseDrillItem item, Cases wanted, Cases other) {
  const objects = {Cases.Aku, Cases.Gen};
  if (objects.contains(wanted) && objects.contains(other)) {
    return !item.combo.sentenceParts.any(
      (part) => !part.isCorrectable && _negation.hasMatch(part.displayValue),
    );
  }
  return !(wanted == Cases.Vok && other == Cases.Nom);
}

final _negation = RegExp(
    r'(^|\s)(ne|ni|nema\w*|nisam|nisi|nije|nismo|niste|nisu)(\s|$)',
    caseSensitive: false);

/// Full forms: the right one, and other cases of the same words.
ChooseFormat? _chooseWord(CaseDrillItem item, Random random) {
  if (!_oneGap(item)) return null;
  final parts = [for (final blank in _blanks(item)) item.part(blank)];
  final right = [for (final part in parts) rightForms(item, part)];
  final cells = [for (final part in parts) cellsFor(item, part)];

  final wrong = <String, ChoiceOption>{};
  for (final info in CaseInfo.all) {
    if (!_isClearlyWrong(item, item.caseOf(parts.last), info.caseType)) {
      continue;
    }
    // The same number first: it differs from the answer only in its case.
    for (final isPlural in [item.combo.isPlural, !item.combo.isPlural]) {
      final forms = <String>[];
      for (final partCells in cells) {
        final cell = partCells
            .where((cell) =>
                cell.caseType == info.caseType && cell.isPlural == isPlural)
            .firstOrNull;
        if (cell != null) forms.add(cell.forms.first);
      }
      if (forms.length != parts.length ||
          [
            for (final (index, form) in forms.indexed)
              right[index].contains(form),
          ].every((isRight) => isRight)) {
        continue;
      }
      final label = forms.join(' ');
      final cases = (caseType: info.caseType, isPlural: isPlural);
      wrong[label] = ChoiceOption(
        label: label,
        forms: forms,
        isCorrect: false,
        cases: [...?wrong[label]?.cases, cases],
      );
    }
  }
  final sameNumber = [
    for (final option in wrong.values)
      if (option.cases.any((c) => c.isPlural == item.combo.isPlural)) option,
  ]..shuffle(random);
  final otherNumber = [
    for (final option in wrong.values)
      if (!sameNumber.contains(option)) option,
  ]..shuffle(random);
  return _withAnswer(item, [...sameNumber, ...otherNumber], random);
}

/// Number and noun together: the wrong ones mix up the gender of the number
/// and the case of either word.
ChooseFormat? _chooseCounted(CaseDrillItem item, Random random) {
  if (!_oneGap(item)) return null;
  final parts = [for (final blank in _blanks(item)) item.part(blank)];
  final right = [for (final part in parts) rightForms(item, part)];

  var phrases = <List<String>>[[]];
  for (final part in parts) {
    final forms = {
      part.correctValues.first,
      // "jedan" has a plural only for things that come in pairs.
      for (final cell in formCells(part.actualObject))
        if (part.actualObject is Noun || !cell.isPlural) cell.forms.first,
    };
    phrases = [
      for (final phrase in phrases)
        for (final form in forms) [...phrase, form],
    ];
  }
  int mistakes(List<String> phrase) => [
        for (final (index, form) in phrase.indexed)
          if (!right[index].contains(form)) form,
      ].length;
  // One mistake is closer to the answer than two.
  final wrong = [
    for (final count in [1, 2])
      ...phrases.where((phrase) => mistakes(phrase) == count).toList()
        ..shuffle(random),
  ];
  return _withAnswer(
    item,
    [
      for (final forms in wrong)
        ChoiceOption(label: forms.join(' '), forms: forms, isCorrect: false),
    ],
    random,
  );
}

ChooseFormat? _withAnswer(
  CaseDrillItem item,
  List<ChoiceOption> wrong,
  Random random,
) {
  if (wrong.length < _wordOptions - 1) return null;
  final answer = [
    for (final blank in _blanks(item)) item.part(blank).correctValues.first,
  ];
  return ChooseFormat([
    ...wrong.take(_wordOptions - 1),
    ChoiceOption(label: answer.join(' '), forms: answer, isCorrect: true),
  ]..shuffle(random));
}

/// The endings of the last word to decline, usually the noun. Null for words
/// whose stem changes too.
ChooseFormat? _chooseEnding(CaseDrillItem item, Random random) {
  if (item.count != null) return null;
  final blank = item.blankIndexes.length - 1;
  final part = item.part(blank);
  final dictionary = switch (part.actualObject) {
    // Not the dictionary entry, which can name the plural too.
    Noun noun => noun.nominativ.singular.first,
    Adjective adjective => adjective.dictionary,
    PersonalPronoun _ || _ => '',
  };
  final stem = dictionary.replaceFirst(RegExp(r'[aeio]$'), '');
  final answer = part.correctValues.first;
  if (stem.length < 2 || !answer.startsWith(stem)) return null;

  final right = rightForms(item, part);
  final wanted = item.caseOf(part);
  final cases = <String, List<({Cases caseType, bool isPlural})>>{};
  for (final cell in cellsFor(item, part)) {
    for (final form in cell.forms) {
      if (!form.startsWith(stem) || right.contains(form)) continue;
      if (!_isClearlyWrong(item, wanted, cell.caseType)) continue;
      cases
          .putIfAbsent(form.substring(stem.length), () => [])
          .add((caseType: cell.caseType, isPlural: cell.isPlural));
    }
  }
  // "No change" is always there, also when it is no form of this word.
  final answerEnding = answer.substring(stem.length);
  if (answerEnding.isNotEmpty) {
    if (right.contains(stem)) return null;
    cases.putIfAbsent('', () => []);
  }
  final isPlural = item.combo.isPlural;
  final others = cases.keys.where((ending) => ending.isNotEmpty).toList()
    ..shuffle(random);
  final near = others
      .where((ending) => cases[ending]!.any((c) => c.isPlural == isPlural));
  final endings = {
    answerEnding,
    '',
    ...near,
    ...others,
  }.take(_endingOptions).toList();
  if (endings.length < _endingOptions) return null;
  endings.remove('');
  endings.shuffle(random);
  return ChooseFormat(
    [
      // The empty pill comes last, as nothing marks it.
      for (final ending in [...endings, ''])
        ChoiceOption(
          label: ending,
          forms: [
            for (final other in _blanks(item))
              other == blank
                  ? '$stem$ending'
                  : item.part(other).correctValues.first,
          ],
          isCorrect: ending == answerEnding,
          cases: cases[ending] ?? const [],
        ),
    ],
    stem: stem,
    endingBlank: blank,
  );
}

/// About half the sentences have every form right; the others have one or more
/// in a wrong case of the same word.
JudgeFormat? _judge(CaseDrillItem item, Random random) {
  final blanks = _blanks(item);
  final wantedCases = {for (final b in blanks) item.caseOf(item.part(b))};
  if (item.count != null ||
      wantedCases.length != 1 ||
      !CaseInfo.all.any((info) => info.caseType == wantedCases.first)) {
    return null;
  }
  final wrong = <int, List<({String form, Cases caseType})>>{};
  for (final blank in blanks) {
    final part = item.part(blank);
    final right = rightForms(item, part);
    final cells = cellsFor(item, part);
    // The number the answer is in, so only the case is wrong.
    final numbers = {
      for (final cell in cells)
        if (cell.caseType == wantedCases.first &&
            cell.forms.any(part.correctValues.contains))
          cell.isPlural,
    };
    final candidates = [
      for (final cell in cells)
        if (numbers.contains(cell.isPlural) &&
            _isClearlyWrong(item, wantedCases.first, cell.caseType))
          for (final form in cell.forms)
            if (!right.contains(form)) (form: form, caseType: cell.caseType),
    ];
    if (candidates.isNotEmpty) wrong[blank] = candidates;
  }
  if (wrong.isEmpty) return null;
  if (random.nextBool()) return JudgeFormat(const {});

  final swapped = wrong.keys.toList()..shuffle(random);
  // Mostly one; now and then every one of them.
  final count = random.nextInt(3) == 0 ? swapped.length : 1;
  return JudgeFormat({
    for (final blank in swapped.take(count))
      blank: wrong[blank]![random.nextInt(wrong[blank]!.length)],
  });
}
