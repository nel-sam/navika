import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/words/numbers.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/personal_pronoun.dart';
import 'package:navika/state/cases/case_drill_item.dart';

/// One cell of a declension table: the interchangeable forms of a word in one
/// case, number and gender.
typedef FormCell = ({
  Cases caseType,
  bool isPlural,
  Genders gender,
  List<String> forms,
});

/// The declension table of [word], a noun, adjective or personal pronoun.
/// Empty for anything else.
List<FormCell> formCells(Object? word) => switch (word) {
      Noun noun => [
          for (final info in CaseInfo.all)
            ..._byNumber(
              info.caseType,
              noun.gender,
              noun.getDeclensionObject(info.caseType).singular,
              noun.getDeclensionObject(info.caseType).plural,
            ),
        ],
      Adjective adjective => _adjectiveCells(adjective),
      PersonalPronoun pronoun => [
          for (final info in CaseInfo.all)
            ..._byNumber(
              info.caseType,
              pronoun.gender,
              pronoun.isPlural
                  ? const []
                  : pronoun.getDeclensions(info.caseType),
              pronoun.isPlural
                  ? pronoun.getDeclensions(info.caseType)
                  : const [],
            ),
        ],
      _ => const [],
    };

List<FormCell> _adjectiveCells(Adjective adjective) {
  // In 21, 31… only the last word changes, the way 1 does.
  const compound = ' jedan';
  final prefix = adjective.dictionary.endsWith(compound)
      ? adjective.dictionary
          .substring(0, adjective.dictionary.length - compound.length + 1)
      : '';
  final declined = prefix.isEmpty ? adjective : CardinalNumbersBank.jedan;
  List<String> full(List<String> forms) =>
      [for (final form in forms) form.isEmpty ? '' : '$prefix$form'];
  return [
    for (final info in CaseInfo.all)
      for (final (gender, forms) in [
        (
          Genders.Masculine,
          declined.getDeclensionObject(info.caseType, false).masculine,
        ),
        (
          Genders.Feminine,
          declined.getDeclensionObject(info.caseType, false).feminine!,
        ),
        (
          Genders.Neuter,
          declined.getDeclensionObject(info.caseType, false).neuter!,
        ),
      ])
        ..._byNumber(
          info.caseType,
          gender,
          full(forms.singular),
          full(forms.plural),
        ),
  ];
}

Iterable<FormCell> _byNumber(
  Cases caseType,
  Genders gender,
  List<String> singular,
  List<String> plural,
) sync* {
  for (final (isPlural, forms) in [(false, singular), (true, plural)]) {
    final shown = forms.where((form) => form.isNotEmpty).toList();
    if (shown.isEmpty) continue;
    yield (
      caseType: caseType,
      isPlural: isPlural,
      gender: gender,
      forms: shown,
    );
  }
}

/// The cells of the word behind [part] that go with the noun of [item]'s
/// sentence. All of them when none of those holds the answer.
List<FormCell> cellsFor(CaseDrillItem item, CaseSentencePart part) {
  final cells = formCells(part.actualObject);
  if (part.actualObject is! Adjective) return cells;
  final gender = item.combo.gender;
  final isAnimate = item.combo.isAnimate || (item.noun?.isAnimate ?? false);
  bool isAnimateObject(FormCell cell) =>
      isAnimate &&
      cell.gender == Genders.Masculine &&
      cell.caseType == Cases.Aku &&
      !cell.isPlural;
  final matching = [
    for (final cell in cells)
      if (cell.gender == gender)
        // Beside a person or an animal the accusative is the genitive form.
        isAnimateObject(cell)
            ? (
                caseType: cell.caseType,
                isPlural: cell.isPlural,
                gender: cell.gender,
                forms: cells
                    .firstWhere((other) =>
                        other.caseType == Cases.Gen &&
                        other.gender == gender &&
                        !other.isPlural)
                    .forms,
              )
            : cell,
  ];
  return matching.any((cell) => cell.forms.any(part.correctValues.contains))
      ? matching
      : cells;
}

/// Every form that would be right for [part]: its answers, and the other
/// forms of the cells they are in, such as velikoga beside velikog.
Set<String> rightForms(CaseDrillItem item, CaseSentencePart part) => {
      ...part.correctValues,
      for (final cell in cellsFor(item, part))
        if (cell.forms.any(part.correctValues.contains)) ...cell.forms,
    };
