import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/lang_data/tested_ability.dart';
import 'package:navika/models/enums.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

/// One Coach question, in the spelling and words of every dialect.
class CoachBankItem {
  const CoachBankItem({
    required this.id,
    required this.question,
    required this.correctIndex,
    required this.choices,
    required this.abilities,
  });

  final String id;

  /// The sentence, with [NChoiceQuestion.blank] where the answer goes.
  final DialectText question;
  final int correctIndex;
  final List<DialectText> choices;
  final List<TestedAbility> abilities;

  NChoiceQuestion of(DialectType dialect) => NChoiceQuestion(
        id: id,
        question: question.of(dialect),
        correctAnswerIndex: correctIndex,
        choices: [for (final choice in choices) choice.of(dialect)],
        testedAbilities: [for (final ability in abilities) ability.id],
      );
}
