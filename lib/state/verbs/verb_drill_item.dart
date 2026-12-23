import 'package:navika/models/enums.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/content_generators/verb_generators.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

/// One form of the conjugation grid: [pronoun] is what the cell shows before
/// the answer, e.g. "ti" or "ona je".
class VerbDrillForm {
  const VerbDrillForm({
    required this.type,
    required this.pronoun,
    required this.person,
    required this.isPlural,
    required this.answer,
  });

  final ConjPronounTypes type;
  final String pronoun;

  /// 1, 2 or 3.
  final int person;
  final bool isPlural;
  final String answer;

  String get key => type.name;
}

/// One verb of a conjugation drill in [tense].
class VerbDrillItem {
  VerbDrillItem({required this.verb, required this.tense})
      : forms = _formsFor(verb, tense) {
    activeFormKey = forms.first.key;
  }

  final Verb verb;
  final VerbTenses tense;
  final List<VerbDrillForm> forms;
  final Map<String, String> _userInput = {};
  final NAnswerAttempt attempt = NAnswerAttempt();
  late String activeFormKey;

  String get studyKey => 'verb:${tense.name}:${verb.infinitive}';

  VerbDrillForm get activeForm => forms.firstWhere(
        (form) => form.key == activeFormKey,
        orElse: () => forms.first,
      );

  String input(String key) => _userInput[key] ?? '';

  void setInput(String key, String value) => _userInput[key] = value;

  void clearInput() => _userInput.clear();

  /// Accepted answers for [form], in either script. [cyrillicFirst] puts the
  /// Cyrillic one first, so a hint fills in Cyrillic.
  List<String> correctValues(VerbDrillForm form,
          {bool cyrillicFirst = false}) =>
      withCyrillic([form.answer], cyrillicFirst: cyrillicFirst);

  bool isSolved(VerbDrillForm form) =>
      universalTextInputStatus(
        value: input(form.key),
        correctValues: correctValues(form),
      ) ==
      NUniversalTextInputStatus.correct;

  int get solvedCount => forms.where(isSolved).length;

  bool get isComplete => forms.every(isSolved);

  /// The first unsolved form after [key], wrapping around; null when all are
  /// solved.
  VerbDrillForm? nextUnsolved(String key) {
    final start = forms.indexWhere((form) => form.key == key);
    for (var offset = 1; offset <= forms.length; offset++) {
      final form = forms[(start + offset) % forms.length];
      if (!isSolved(form)) return form;
    }
    return null;
  }

  NAnswerField answerField(VerbDrillForm form) => (
        key: form.key,
        value: input(form.key),
        correctValues: correctValues(form),
      );

  List<NAnswerField> get answerFields => forms.map(answerField).toList();

  static List<VerbDrillForm> _formsFor(Verb verb, VerbTenses tense) {
    VerbDrillForm form(
      ConjPronounTypes type,
      String pronoun,
      int person, {
      bool isPlural = false,
    }) =>
        VerbDrillForm(
          type: type,
          pronoun: pronoun,
          person: person,
          isPlural: isPlural,
          answer: verb.getConjugation(tense, type),
        );

    if (tense == VerbTenses.PastPerfect) {
      // The past tense is "sam/si/je…" plus a participle that agrees with the
      // subject's gender, so every gender is its own form.
      return [
        form(ConjPronounTypes.jaMasc, 'ja sam (m)', 1),
        form(ConjPronounTypes.JaFem, 'ja sam (ž)', 1),
        form(ConjPronounTypes.tiMasc, 'ti si (m)', 2),
        form(ConjPronounTypes.tiFem, 'ti si (ž)', 2),
        form(ConjPronounTypes.on, 'on je', 3),
        form(ConjPronounTypes.ona, 'ona je', 3),
        form(ConjPronounTypes.ono, 'ono je', 3),
        form(ConjPronounTypes.miMasc, 'mi smo (m)', 1, isPlural: true),
        form(ConjPronounTypes.miFem, 'mi smo (ž)', 1, isPlural: true),
        form(ConjPronounTypes.viMasc, 'vi ste (m)', 2, isPlural: true),
        form(ConjPronounTypes.viFem, 'vi ste (ž)', 2, isPlural: true),
        form(ConjPronounTypes.oni, 'oni su', 3, isPlural: true),
        form(ConjPronounTypes.one, 'one su', 3, isPlural: true),
        form(ConjPronounTypes.onaPl, 'ona su', 3, isPlural: true),
      ];
    }
    return [
      form(ConjPronounTypes.jaMasc, 'ja', 1),
      form(ConjPronounTypes.tiMasc, 'ti', 2),
      form(ConjPronounTypes.on, 'on', 3),
      form(ConjPronounTypes.miMasc, 'mi', 1, isPlural: true),
      form(ConjPronounTypes.viMasc, 'vi', 2, isPlural: true),
      form(ConjPronounTypes.oni, 'oni', 3, isPlural: true),
    ];
  }
}

/// Every verb of [dialect], to drill in [tense].
List<VerbDrillItem> verbDrillPool({
  required VerbTenses tense,
  required DialectType dialect,
}) =>
    VerbGenerators(dialect: dialect)
        .createExercises(ExerciseTypes.unspecified, dialect)
        .map((state) => VerbDrillItem(verb: state.verb, tense: tense))
        .toList();
