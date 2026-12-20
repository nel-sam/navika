import 'package:navika/models/enums.dart';

/// A noun after "my", the parts that show its gender between `**`, and the
/// key of its translation.
typedef GenderExample = ({String text, String translationKey});

/// How to recognize the nouns of one gender.
class GenderGuideContent {
  const GenderGuideContent({
    required this.gender,
    required this.nameKey,
    required this.ruleKey,
    required this.examples,
    this.exceptionKey,
    this.exceptions = const [],
  });

  final Genders gender;
  final String nameKey;

  /// The key of the usual ending.
  final String ruleKey;
  final List<GenderExample> examples;

  /// The key of a sentence about the nouns that don't follow the rule.
  final String? exceptionKey;
  final List<GenderExample> exceptions;

  /// The genders in the order of the declension table's columns. Serbian is
  /// ekavian, so some words change with the [dialect].
  static List<GenderGuideContent> of(DialectType dialect) {
    final serbian = dialect == DialectType.Serbia;
    return [
      GenderGuideContent(
        gender: Genders.Feminine,
        nameKey: 'feminine',
        ruleKey: 'genderRuleFem',
        examples: [
          (text: 'moj**a** kuć**a**', translationKey: 'genderEx_house'),
          (
            text: serbian ? 'moj**a** devojk**a**' : 'moj**a** djevojk**a**',
            translationKey: 'genderEx_girlfriend',
          ),
        ],
        exceptionKey: 'genderExceptionFem',
        exceptions: const [
          (text: 'moj**a** ljubav', translationKey: 'genderEx_love'),
          (text: 'moj**a** mladost', translationKey: 'genderEx_youth'),
        ],
      ),
      const GenderGuideContent(
        gender: Genders.Masculine,
        nameKey: 'masculine',
        ruleKey: 'genderRuleMasc',
        examples: [
          (text: 'moj gra**d**', translationKey: 'genderEx_city'),
          (text: 'moj bra**t**', translationKey: 'genderEx_brother'),
        ],
        exceptionKey: 'genderExceptionMasc',
        exceptions: [
          (text: 'moj tata', translationKey: 'genderEx_dad'),
          (text: 'moj posao', translationKey: 'genderEx_job'),
        ],
      ),
      GenderGuideContent(
        gender: Genders.Neuter,
        nameKey: 'neuter',
        ruleKey: 'genderRuleNeut',
        examples: [
          (text: 'moj**e** sel**o**', translationKey: 'genderEx_village'),
          (
            text: serbian ? 'moj**e** det**e**' : 'moj**e** dijet**e**',
            translationKey: 'genderEx_child',
          ),
        ],
      ),
    ];
  }
}
