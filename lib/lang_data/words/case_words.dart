import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/demonstrative_pronouns.dart';
import 'package:navika/lang_data/words/ekavian/adjectives_ekavian.dart';
import 'package:navika/lang_data/words/ekavian/nouns_ekavian.dart';
import 'package:navika/lang_data/words/ijekavian/adjectives_ijekavian.dart';
import 'package:navika/lang_data/words/ijekavian/nouns_ijekavian.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/noun.dart';

/// A noun, adjective, possessive or demonstrative to practice, with its form
/// in either standard, e.g. "kava" and "kafa". Add every new word of the word
/// banks to the lists here.
class CaseWord {
  const CaseWord._(this._ijekavian, this._ekavian);

  const CaseWord._same(Object word) : this._(word, word);

  /// Each a [Noun] or an [Adjective]. The Ekavian one is null for a word that
  /// only Croatian and Bosnian use.
  final Object _ijekavian;
  final Object? _ekavian;

  /// Whether [word], the word behind a blank, is this one in any dialect.
  bool matches(Object? word) =>
      word != null &&
      (identical(word, _ijekavian) || identical(word, _ekavian));

  /// The dictionary form to show in [dialect], null when it has none.
  /// Bosnian sentences take some words from the Ekavian bank ("kafa"), so
  /// there the form is the one that [practiced], the words behind the blanks,
  /// holds.
  String? dictionary(DialectType dialect, Set<Object> practiced) {
    final ekavian = _ekavian;
    final useEkavian = switch (dialect) {
      DialectType.Croatia => false,
      DialectType.Serbia => true,
      DialectType.Bosnia => !practiced.contains(_ijekavian) &&
          ekavian != null &&
          practiced.contains(ekavian),
    };
    return switch (useEkavian ? ekavian : _ijekavian) {
      Noun noun => noun.dictionary,
      Adjective adjective => adjective.dictionary,
      _ => null,
    };
  }

  static final List<CaseWord> nouns = [
    CaseWord._same(NounBankGeneral.srbijanka),
    CaseWord._same(NounBankGeneral.srbin),
    CaseWord._same(NounBankGeneral.hrvatica),
    CaseWord._same(NounBankGeneral.hrvat),
    CaseWord._same(NounBankGeneral.balkanac),
    CaseWord._same(NounBankGeneral.karolina),
    CaseWord._same(NounBankGeneral.ivan),
    CaseWord._same(NounBankGeneral.gospodica),
    CaseWord._same(NounBankGeneral.gospodin),
    CaseWord._same(NounBankGeneral.prijatelj),
    CaseWord._same(NounBankGeneral.selo),
    CaseWord._same(NounBankGeneral.more),
    CaseWord._same(NounBankGeneral.pravilo),
    CaseWord._same(NounBankGeneral.slon),
    CaseWord._same(NounBankGeneral.jezero),
    CaseWord._same(NounBankGeneral.ruka),
    CaseWord._same(NounBankGeneral.meso),
    CaseWord._same(NounBankGeneral.poklon),
    CaseWord._same(NounBankGeneral.grad),
    CaseWord._same(NounBankGeneral.centar),
    CaseWord._same(NounBankGeneral.caj),
    CaseWord._same(NounBankGeneral.pekara),
    CaseWord._same(NounBankGeneral.zivot),
    CaseWord._same(NounBankGeneral.torta),
    CaseWord._same(NounBankGeneral.ananas),
    CaseWord._same(NounBankGeneral.francuska),
    CaseWord._same(NounBankGeneral.bosna),
    CaseWord._same(NounBankGeneral.srbija),
    CaseWord._same(NounBankGeneral.lice),
    CaseWord._same(NounBankGeneral.zena),
    CaseWord._same(NounBankGeneral.sestra),
    CaseWord._same(NounBankGeneral.majka),
    CaseWord._same(NounBankGeneral.bratBraca),
    CaseWord._same(NounBankGeneral.muskarac),
    CaseWord._same(NounBankGeneral.otac),
    CaseWord._same(NounBankGeneral.sin),
    CaseWord._same(NounBankGeneral.ljubav),
    CaseWord._same(NounBankGeneral.telefon),
    CaseWord._same(NounBankGeneral.knjiga),
    CaseWord._(NounBankGeneral.proljece, NounsEkavian.prolece),
    CaseWord._same(NounBankGeneral.jesen),
    CaseWord._same(NounBankGeneral.zima),
    CaseWord._same(NounBankGeneral.bolnica),
    CaseWord._same(NounBankGeneral.krevet),
    CaseWord._same(NounBankGeneral.pas),
    CaseWord._same(NounBankGeneral.gitara),
    CaseWord._same(NounBankGeneral.pivo),
    CaseWord._same(NounBankGeneral.bolest),
    CaseWord._same(NounBankGeneral.bicikl),
    CaseWord._same(NounBankGeneral.godina),
    CaseWord._same(NounBankGeneral.kuca),
    CaseWord._same(NounBankGeneral.macka),
    CaseWord._same(NounBankGeneral.cesta),
    CaseWord._same(NounBankGeneral.razlog),
    CaseWord._(NounsIjekavian.mjesto, NounsEkavian.mesto),
    CaseWord._(NounsIjekavian.kava, NounsEkavian.kafa),
    CaseWord._(NounsIjekavian.sto, NounsEkavian.sta),
    CaseWord._(NounsIjekavian.covjek, NounsEkavian.covek),
    CaseWord._(NounsIjekavian.stol, NounsEkavian.stol),
    CaseWord._(NounsIjekavian.zrakoplov, NounsEkavian.avion),
    CaseWord._(NounsIjekavian.djevojka, NounsEkavian.devojka),
    CaseWord._(NounsIjekavian.ljeto, NounsEkavian.leto),
    CaseWord._(NounsIjekavian.obitelj, null),
    CaseWord._(NounsIjekavian.mjesec, NounsEkavian.mesec),
    CaseWord._(NounsIjekavian.djeca, NounsEkavian.deca),
  ];

  static final List<CaseWord> adjectives = [
    CaseWord._same(AdjectiveBankGeneral.sestrin),
    CaseWord._same(AdjectiveBankGeneral.bakin),
    CaseWord._same(AdjectiveBankGeneral.denisov),
    CaseWord._same(AdjectiveBankGeneral.marijin),
    CaseWord._same(AdjectiveBankGeneral.anin),
    CaseWord._same(AdjectiveBankGeneral.japanski),
    CaseWord._same(AdjectiveBankGeneral.balkanski),
    CaseWord._same(AdjectiveBankGeneral.desni),
    CaseWord._same(AdjectiveBankGeneral.topao),
    CaseWord._same(AdjectiveBankGeneral.mladi),
    CaseWord._same(AdjectiveBankGeneral.najveci),
    CaseWord._same(AdjectiveBankGeneral.strogi),
    CaseWord._same(AdjectiveBankGeneral.ljubazan),
    CaseWord._same(AdjectiveBankGeneral.azijski),
    CaseWord._same(AdjectiveBankGeneral.mali),
    CaseWord._same(AdjectiveBankGeneral.brzi),
    CaseWord._same(AdjectiveBankGeneral.crni),
    CaseWord._same(AdjectiveBankGeneral.dobri),
    CaseWord._same(AdjectiveBankGeneral.neki),
    CaseWord._same(AdjectiveBankGeneral.ciji),
    CaseWord._same(AdjectiveBankGeneral.prvi),
    CaseWord._same(AdjectiveBankGeneral.dugi),
    CaseWord._same(AdjectiveBankGeneral.velik),
    CaseWord._same(AdjectiveBankGeneral.nov),
    CaseWord._same(AdjectiveBankGeneral.star),
    CaseWord._same(AdjectiveBankGeneral.hladan),
    CaseWord._same(AdjectiveBankGeneral.vruc),
    CaseWord._same(AdjectiveBankGeneral.drug),
    CaseWord._same(AdjectiveBankGeneral.skup),
    CaseWord._same(AdjectiveBankGeneral.tuzan),
    CaseWord._(AdjectiveBankGeneral.sretan, AdjectivesEkavian.srecan),
    CaseWord._same(AdjectiveBankGeneral.sladak),
    CaseWord._same(AdjectiveBankGeneral.bolji),
    CaseWord._same(AdjectiveBankGeneral.najbolji),
    CaseWord._(AdjectivesIjekavian.najljepsi, AdjectivesEkavian.najlepsi),
    CaseWord._(AdjectivesIjekavian.lijep, AdjectivesEkavian.lep),
    CaseWord._(AdjectivesIjekavian.bijel, AdjectivesEkavian.bel),
  ];

  static final List<CaseWord> possessives = [
    CaseWord._same(PossessivePronounBank.moj),
    CaseWord._same(PossessivePronounBank.tvoj),
    CaseWord._same(PossessivePronounBank.svoj),
    CaseWord._same(PossessivePronounBank.njegov),
    CaseWord._same(PossessivePronounBank.njezin),
    CaseWord._same(PossessivePronounBank.njihov),
    CaseWord._same(PossessivePronounBank.nas),
    CaseWord._same(PossessivePronounBank.vas),
  ];

  static final List<CaseWord> demonstratives = [
    // Kept in the bank of possessives, but a demonstrative.
    CaseWord._same(PossessivePronounBank.ovaj),
    CaseWord._same(DemonstrativePronouns.taj),
    CaseWord._same(DemonstrativePronouns.onaj),
    CaseWord._same(DemonstrativePronouns.svaki),
    CaseWord._same(DemonstrativePronouns.koji),
  ];

  static final List<CaseWord> all = [
    ...nouns,
    ...adjectives,
    ...possessives,
    ...demonstratives,
  ];
}
