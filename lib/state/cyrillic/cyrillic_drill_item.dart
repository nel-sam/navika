import 'dart:math';

import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:navika/lang_data/tested_ability.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';

/// The letters that look or sound most like each letter, closest first.
const confusableLetters = {
  'а': 'оеуис',
  'б': 'впдгф',
  'в': 'бфзсе',
  'г': 'кдтпђ',
  'д': 'ђџтлб',
  'ђ': 'дџћчж',
  'е': 'зсаио',
  'ж': 'хшчџћ',
  'з': 'сежвц',
  'и': 'јнупе',
  'ј': 'иђгљу',
  'к': 'гхжтн',
  'л': 'љдптњ',
  'љ': 'лњђћј',
  'м': 'нњтшл',
  'н': 'њмипх',
  'њ': 'нљђћм',
  'о': 'аеусф',
  'п': 'рнлтб',
  'р': 'пвфбг',
  'с': 'цзешо',
  'т': 'гдпмћ',
  'ћ': 'чђџцш',
  'у': 'ичојх',
  'ф': 'впхбс',
  'х': 'жкчшг',
  'ц': 'чћџшж',
  'ч': 'ћџцшж',
  'џ': 'ђдчћц',
  'ш': 'жчћцџ',
};

/// A short word with the sound of each Latin letter, the same in every
/// dialect.
const letterExamples = {
  'a': 'auto',
  'b': 'brat',
  'c': 'cipela',
  'č': 'čaj',
  'ć': 'kuća',
  'd': 'dom',
  'dž': 'džep',
  'đ': 'đak',
  'e': 'ekran',
  'f': 'film',
  'g': 'grad',
  'h': 'hotel',
  'i': 'ime',
  'j': 'jabuka',
  'k': 'kiša',
  'l': 'lav',
  'lj': 'ljubav',
  'm': 'more',
  'n': 'noć',
  'nj': 'konj',
  'o': 'oko',
  'p': 'pas',
  'r': 'ruka',
  's': 'sestra',
  'š': 'šuma',
  't': 'torba',
  'u': 'ulica',
  'v': 'voda',
  'z': 'zima',
  'ž': 'žena',
};

/// One sentence of the Cyrillic drill, written letter by letter, and how the
/// attempt went.
class CyrillicDrillItem {
  CyrillicDrillItem(this.sentence, this.dialect, {Random? random})
      : _random = random ?? Random() {
    _skipSharedCharacters();
  }

  static const _answerKey = 'answer';

  final CyrillicBankItem sentence;
  final DialectType dialect;
  final Random _random;
  final NAnswerAttempt attempt = NAnswerAttempt();

  /// The sentence in the Latin spelling of [dialect].
  late final String latin = sentence.latinFor(dialect);
  late final List<ScriptLetter> letters = cyrillicLetters(latin);
  String get cyrillic => toCyrillic(latin);

  /// Identifies the sentence for saved progress.
  ///
  /// Careful: changing a sentence, even to fix a typo, resets its progress.
  String get studyKey => 'cyrillic:$latin';

  /// How many of [letters] are written.
  int _position = 0;
  int get position => _position;

  /// The pills for the next letter; empty when the sentence is done.
  List<String> options = const [];

  /// Options that were tapped by mistake or taken away by a hint.
  final Set<String> wrongTaps = {};
  final Set<String> removed = {};

  /// The mistake the note explains, until the right letter is found.
  String? lastWrong;

  bool get isDone => _position == letters.length;
  ScriptLetter? get next => isDone ? null : letters[_position];
  String get written =>
      letters.take(_position).map((letter) => letter.cyrillic).join();

  NAnswerField get answerField =>
      (key: _answerKey, value: written, correctValues: [cyrillic]);

  Map<String, StudyResult> get abilityResults =>
      {TestedAbility.cyrillicWriting.id: attempt.result};

  /// Taps [option]; true when it is the next letter.
  bool pick(String option) {
    final next = this.next;
    if (next == null) return false;
    if (option != next.cyrillic) {
      wrongTaps.add(option);
      lastWrong = option;
      attempt.leaveQuestion([answerField]);
      return false;
    }
    _position++;
    _skipSharedCharacters();
    return true;
  }

  /// The wrong options a hint can still take away.
  List<String> get removable => [
        for (final option in options)
          if (option != next?.cyrillic &&
              !wrongTaps.contains(option) &&
              !removed.contains(option))
            option,
      ];

  void hint() {
    final options = removable;
    if (options.isEmpty) return;
    attempt.useHint(_answerKey);
    removed.add(options[_random.nextInt(options.length)]);
  }

  /// Spaces, punctuation and digits write themselves.
  void _skipSharedCharacters() {
    while (!isDone &&
        !confusableLetters
            .containsKey(letters[_position].cyrillic.toLowerCase())) {
      _position++;
    }
    wrongTaps.clear();
    removed.clear();
    lastWrong = null;
    options = _optionsFor(next?.cyrillic);
  }

  List<String> _optionsFor(String? letter) {
    if (letter == null) return const [];
    final lower = letter.toLowerCase();
    final isUpper = letter != lower;
    return [
      letter,
      for (final wrong in confusableLetters[lower]!.split(''))
        isUpper ? wrong.toUpperCase() : wrong,
    ]..shuffle(_random);
  }

  /// The first word with lj, nj or dž, to explain in the end; null without
  /// one.
  List<ScriptLetter>? get digraphWord {
    var word = <ScriptLetter>[];
    for (final letter in letters) {
      if (confusableLetters.containsKey(letter.cyrillic.toLowerCase())) {
        word.add(letter);
        continue;
      }
      if (word.any((letter) => letter.latin.length > 1)) return word;
      word = [];
    }
    return word.any((letter) => letter.latin.length > 1) ? word : null;
  }
}
