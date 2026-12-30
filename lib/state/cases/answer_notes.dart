import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// The cases each preposition takes, for explaining an answer: those of the
/// preposition drill, spelled the way of each dialect, and more.
final prepositionCases = <String, Set<Cases>>{
  for (final level in prepositionLevels)
    for (final preposition in level.prepositions)
      for (final dialect in DialectType.values)
        preposition.text.of(dialect): {level.caseType},
  'bez': {Cases.Gen},
  'blizu': {Cases.Gen},
  'do': {Cases.Gen},
  'ispod': {Cases.Gen},
  'ispred': {Cases.Gen},
  'iz': {Cases.Gen},
  'iza': {Cases.Gen},
  'između': {Cases.Gen},
  'iznad': {Cases.Gen},
  'kod': {Cases.Gen},
  'nakon': {Cases.Gen},
  'od': {Cases.Gen},
  'oko': {Cases.Gen},
  'pored': {Cases.Gen},
  'preko': {Cases.Gen},
  'protiv': {Cases.Gen},
  'zbog': {Cases.Gen},
  'k': {Cases.Dat},
  'ka': {Cases.Dat},
  'prema': {Cases.Dat},
  'kroz': {Cases.Aku},
  'niz': {Cases.Aku},
  'uz': {Cases.Aku},
  'o': {Cases.Lok},
  'pri': {Cases.Lok},
  'na': {Cases.Aku, Cases.Lok},
  'u': {Cases.Aku, Cases.Lok},
  'po': {Cases.Aku, Cases.Lok},
  'za': {Cases.Aku, Cases.Ins},
  'među': {Cases.Aku, Cases.Ins},
  'nad': {Cases.Aku, Cases.Ins},
  'pod': {Cases.Aku, Cases.Ins},
  'pred': {Cases.Aku, Cases.Ins},
  's': {Cases.Gen, Cases.Ins},
  'sa': {Cases.Gen, Cases.Ins},
};

/// Why the picked option of [format] is wrong. Key words are between `**`.
/// [script] writes the sentence's words in the script on screen.
String chooseNote(
  CaseDrillItem item,
  ChooseFormat format, {
  required String Function(String text) script,
}) {
  final picked = format.picked!;
  final endingBlank = format.endingBlank;
  String shown(ChoiceOption option) =>
      endingBlank == null ? option.forms.join(' ') : option.forms[endingBlank];
  final String rule;
  if (item.count != null) {
    final extraInfo = item.combo.extraInfo.trim();
    rule = extraInfo.isNotEmpty ? extraInfo : N.t(item.countingRuleKey);
  } else {
    rule = _rule(
      item,
      item.part(item.blankIndexes.length - 1),
      shown(format.correct),
      script,
    );
  }
  return [
    rule,
    if (picked.cases.isNotEmpty)
      N.t('noteFormIs', inserts: [
        script(shown(picked)),
        _caseNames(picked.cases, item.combo.isPlural),
      ]),
    if (item.count == null) ..._extraInfo(item),
  ].join(' ');
}

/// Why the sentence of [format] is right or wrong.
String judgeNote(
  CaseDrillItem item,
  JudgeFormat format, {
  required String Function(String text) script,
}) {
  final blanks = [for (var b = 0; b < item.blankIndexes.length; b++) b];
  final wrong = blanks.where(format.wrongForms.containsKey).toList();
  final right = [
    for (final blank in blanks)
      if (!wrong.contains(blank)) blank,
  ];
  // Neighboring words read as one phrase, others as a list.
  String forms(List<int> blanks) {
    final text = StringBuffer();
    for (final (index, blank) in blanks.indexed) {
      if (index > 0) {
        final distance =
            item.blankIndexes[blank] - item.blankIndexes[blanks[index - 1]];
        text.write(distance == 1 ? ' ' : ', ');
      }
      text.write(item.part(blank).correctValues.first);
    }
    return '$text';
  }

  final explained = wrong.isEmpty ? right : wrong;
  return [
    _rule(
      item,
      item.part(explained.last),
      forms(explained),
      script,
    ),
    if (wrong.isNotEmpty && right.isNotEmpty)
      N.t('noteAlreadyRight', inserts: [
        script(forms(right)),
      ]),
    ..._extraInfo(item),
  ].join(' ');
}

Iterable<String> _extraInfo(CaseDrillItem item) sync* {
  final extraInfo = item.combo.extraInfo.trim();
  if (extraInfo.isEmpty) return;
  yield extraInfo.endsWith('.') ? extraInfo : '$extraInfo.';
}

/// "**bez** takes the genitive, so it's **šećera**."
String _rule(
  CaseDrillItem item,
  CaseSentencePart part,
  String answer,
  String Function(String text) script,
) {
  final caseType = item.caseOf(part);
  final preposition = _prepositionBefore(item);
  if (preposition != null &&
      (prepositionCases[preposition]?.contains(caseType) ?? false)) {
    return N.t('notePreposition', inserts: [
      script(preposition),
      N.t('caseName_${caseType.name}'),
      script(answer),
    ]);
  }
  if (caseType == Cases.Unspecified || caseType == Cases.All) {
    return N.t('noteAnswer', inserts: [script(answer)]);
  }
  return N.t('noteCase', inserts: [
    N.t('caseName_${caseType.name}'),
    script(answer),
  ]);
}

/// The word right before the first blank, if it is a preposition.
String? _prepositionBefore(CaseDrillItem item) {
  final index = item.blankIndexes.first - 1;
  if (index < 0) return null;
  final word = item.combo.sentenceParts[index].displayValue
      .trim()
      .split(' ')
      .last
      .toLowerCase();
  return prepositionCases.containsKey(word) ? word : null;
}

/// "dative / locative", or "dative plural" when the form is only in the
/// other number.
String _caseNames(
  List<({Cases caseType, bool isPlural})> cases,
  bool isPlural,
) {
  final sameNumber = cases.where((c) => c.isPlural == isPlural).toList();
  if (sameNumber.isNotEmpty) {
    return {for (final c in sameNumber) N.t('caseName_${c.caseType.name}')}
        .join(' / ');
  }
  return {
    for (final c in cases)
      N.t(
        c.isPlural ? 'caseNamePlural' : 'caseNameSingular',
        inserts: [N.t('caseName_${c.caseType.name}')],
      ),
  }.join(' / ');
}
