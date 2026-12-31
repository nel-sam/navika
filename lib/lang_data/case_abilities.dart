import 'package:navika/lang_data/tested_ability.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/personal_pronoun.dart';

/// The ability to put [word] in [caseType]: a noun, an adjective or a
/// pronoun. Null for anything else.
TestedAbility? caseWordAbility(Cases caseType, Object? word) => switch (word) {
      Noun() => _nounAbility(caseType),
      Adjective() => _adjectiveAbility(caseType),
      PersonalPronoun() => _pronounAbility(caseType),
      _ => null,
    };

/// The ability to put a word in the singular or plural of [caseType].
TestedAbility? caseNumberAbility(Cases caseType, {required bool isPlural}) =>
    isPlural ? _pluralAbility(caseType) : _singularAbility(caseType);

TestedAbility? _nounAbility(Cases caseType) => switch (caseType) {
      Cases.Nom => TestedAbility.caseNominativeNoun,
      Cases.Gen => TestedAbility.caseGenitiveNoun,
      Cases.Dat => TestedAbility.caseDativeNoun,
      Cases.Aku => TestedAbility.caseAccusativeNoun,
      Cases.Vok => TestedAbility.caseVocativeNoun,
      Cases.Lok => TestedAbility.caseLocativeNoun,
      Cases.Ins => TestedAbility.caseInstrumentalNoun,
      _ => null,
    };

TestedAbility? _adjectiveAbility(Cases caseType) => switch (caseType) {
      Cases.Nom => TestedAbility.caseNominativeAdjective,
      Cases.Gen => TestedAbility.caseGenitiveAdjective,
      Cases.Dat => TestedAbility.caseDativeAdjective,
      Cases.Aku => TestedAbility.caseAccusativeAdjective,
      Cases.Vok => TestedAbility.caseVocativeAdjective,
      Cases.Lok => TestedAbility.caseLocativeAdjective,
      Cases.Ins => TestedAbility.caseInstrumentalAdjective,
      _ => null,
    };

TestedAbility? _pronounAbility(Cases caseType) => switch (caseType) {
      Cases.Nom => TestedAbility.caseNominativePronoun,
      Cases.Gen => TestedAbility.caseGenitivePronoun,
      Cases.Dat => TestedAbility.caseDativePronoun,
      Cases.Aku => TestedAbility.caseAccusativePronoun,
      Cases.Lok => TestedAbility.caseLocativePronoun,
      Cases.Ins => TestedAbility.caseInstrumentalPronoun,
      _ => null,
    };

TestedAbility? _singularAbility(Cases caseType) => switch (caseType) {
      Cases.Nom => TestedAbility.caseNominativeSingular,
      Cases.Gen => TestedAbility.caseGenitiveSingular,
      Cases.Dat => TestedAbility.caseDativeSingular,
      Cases.Aku => TestedAbility.caseAccusativeSingular,
      Cases.Vok => TestedAbility.caseVocativeSingular,
      Cases.Lok => TestedAbility.caseLocativeSingular,
      Cases.Ins => TestedAbility.caseInstrumentalSingular,
      _ => null,
    };

TestedAbility? _pluralAbility(Cases caseType) => switch (caseType) {
      Cases.Nom => TestedAbility.caseNominativePlural,
      Cases.Gen => TestedAbility.caseGenitivePlural,
      Cases.Dat => TestedAbility.caseDativePlural,
      Cases.Aku => TestedAbility.caseAccusativePlural,
      Cases.Vok => TestedAbility.caseVocativePlural,
      Cases.Lok => TestedAbility.caseLocativePlural,
      Cases.Ins => TestedAbility.caseInstrumentalPlural,
      _ => null,
    };
