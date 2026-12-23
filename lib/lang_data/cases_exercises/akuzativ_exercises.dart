import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/demonstrative_pronouns.dart';
import 'package:navika/lang_data/words/ekavian/adjectives_ekavian.dart';
import 'package:navika/lang_data/words/ekavian/nouns_ekavian.dart';
import 'package:navika/lang_data/words/ijekavian/adjectives_ijekavian.dart';
import 'package:navika/lang_data/words/ijekavian/nouns_ijekavian.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/personal_pronouns.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/enums.dart';

class AkuzativExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Aku;

  AkuzativExercises(DialectType dialect) {
    this.isCroatian = dialect == DialectType.Croatia;
    this.isSerbian = dialect == DialectType.Serbia;
  }

  Noun get _covjek => isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek;
  Noun get _djeca => isSerbian ? NounsEkavian.deca : NounsIjekavian.djeca;
  Noun get _djevojka =>
      isSerbian ? NounsEkavian.devojka : NounsIjekavian.djevojka;
  Noun get _mjesto => isSerbian ? NounsEkavian.mesto : NounsIjekavian.mjesto;
  Noun get _proljece =>
      isSerbian ? NounsEkavian.prolece : NounsIjekavian.proljece;
  Noun get _stol => isSerbian ? NounsEkavian.stol : NounsIjekavian.stol;
  Adjective get _sretan =>
      isSerbian ? AdjectivesEkavian.srecan : AdjectiveBankGeneral.sretan;

  List<PANCombo> get general => [
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Sto_jedes'),
          // Što/Šta jedeš?
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: isCroatian ? NounsIjekavian.sto : NounsEkavian.sta,
              displayValue: isCroatian
                  ? NounsIjekavian.sto.dictionary
                  : NounsEkavian.sta.dictionary,
              correctValues: isCroatian
                  ? NounsIjekavian.sto.akuzativ.singular
                  : NounsEkavian.sta.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'jedeš?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bosna.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Idemo_u_Bosnu'),
          // Idemo u Bosnu
          extraInfo: N.t('extrainfo_aku_for_movement'),
          sentenceParts: [
            CaseSentencePart(displayValue: 'Idemo u'),
            CaseSentencePart(
              displayValue: NounBankGeneral.bosna.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.bosna,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.bosna.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bicikl.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Slikao_sam_svoj_bicikl'),
          // Slikao sam svoj bicikl
          sentenceParts: [
            CaseSentencePart(displayValue: 'Slikao sam'),
            CaseSentencePart(
              displayValue: PossessivePronounBank.svoj.dictionary,
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              grammarType: GrammarTypes.possessivePronoun,
              correctValues:
                  PossessivePronounBank.svoj.akuzativ!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.bicikl.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.bicikl,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.bicikl.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.krevet.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Jeste_li_kupili_novi_krevet'),
          // Jeste li kupili novi krevet?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Jeste li kupili'),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.nov.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.nov.akuzativ!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.krevet.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.krevet,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.krevet.akuzativ.singular,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.ananas.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Jedeš_li_ananas'),
          // Jedeš li ananas?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Jedeš li'),
            CaseSentencePart(
              displayValue: NounBankGeneral.ananas.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.ananas,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.ananas.akuzativ.singular,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bolest.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Mrzim_bolesti'),
          // Mrzim bolesti
          sentenceParts: [
            CaseSentencePart(displayValue: 'Mrzim'),
            CaseSentencePart(
              displayValue: NounBankGeneral.bolest.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.bolest,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.bolest.akuzativ.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bolnica.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Grad_je_izgradio_bolnicu'),
          // Grad je izgradio bolnicu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Grad je izgradio'),
            CaseSentencePart(
              displayValue: NounBankGeneral.bolnica.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.bolnica,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.bolnica.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.zena.gender,
          isPlural: false,
          isAnimate: false,
          extraInfo: N.t('extrainfo_akuzativ_with_za'),
          translation: N.t('ex_Napisao_je_pjesmu_za_svoju_ženu'),
          // Napisao je pjesmu za svoju ženu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sviđa mi se pjesme za'),
            CaseSentencePart(
              displayValue: PossessivePronounBank.svoj.dictionary,
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              grammarType: GrammarTypes.possessivePronoun,
              correctValues:
                  PossessivePronounBank.svoj.akuzativ!.feminine!.singular,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.zena.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.zena,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.zena.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.pivo.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Moram_pronaci_pivo'),
          // Moram pronaći pivo
          sentenceParts: [
            CaseSentencePart(displayValue: 'Moram pronaći'),
            CaseSentencePart(
              displayValue: NounBankGeneral.pivo.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.pivo,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.pivo.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.torta.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Ne_znas_koje_torte_odabrati'),
          // Ne znaš koje torte odabrati?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne znaš'),
            CaseSentencePart(
              displayValue: DemonstrativePronouns.koji.dictionary,
              isCorrectable: true,
              actualObject: DemonstrativePronouns.koji,
              grammarType: GrammarTypes.demonstrativePronoun,
              correctValues:
                  DemonstrativePronouns.koji.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.torta.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.torta,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.torta.akuzativ.plural,
            ),
            CaseSentencePart(displayValue: 'odabrati?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.macka.gender,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Zelim_kupiti_bijele_macke'),
          // Želim kupiti bijele mačke
          sentenceParts: [
            CaseSentencePart(
                displayValue: !isSerbian ? 'Želim kupiti' : 'Želim da kupim'),
            CaseSentencePart(
              displayValue: !isSerbian
                  ? AdjectivesIjekavian.bijel.dictionary
                  : AdjectivesEkavian.bel.dictionary,
              isCorrectable: true,
              actualObject: !isSerbian
                  ? AdjectivesIjekavian.bijel
                  : AdjectivesEkavian.bel,
              grammarType: GrammarTypes.adjective,
              correctValues: !isSerbian
                  ? AdjectivesIjekavian.bijel.akuzativ!.feminine!.plural
                  : AdjectivesEkavian.bel.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.macka.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.macka.akuzativ.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.jezero.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Vidio_sam_lijepa_jezera_u_Crnoj_Gori'),
          // Vidio sam lijepa jezera u Crnoj Gori
          sentenceParts: [
            CaseSentencePart(
                displayValue: isCroatian ? 'Vidio sam' : 'Video sam'),
            CaseSentencePart(
              displayValue: !isSerbian
                  ? AdjectivesIjekavian.lijep.dictionary
                  : AdjectivesEkavian.lep.dictionary,
              isCorrectable: true,
              actualObject: !isSerbian
                  ? AdjectivesIjekavian.lijep
                  : AdjectivesEkavian.lep,
              grammarType: GrammarTypes.adjective,
              correctValues: !isSerbian
                  ? AdjectivesIjekavian.lijep.akuzativ!.feminine!.plural
                  : AdjectivesEkavian.lep.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.jezero.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.jezero,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.jezero.akuzativ.plural,
            ),
            CaseSentencePart(displayValue: 'u Crnoj Gori')
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.poklon.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Za_vas_smo_odabrali_najbolje_poklone'),
          // Za vas smo odabrali najbolje poklone
          sentenceParts: [
            CaseSentencePart(displayValue: 'Za vas smo odabrali'),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.najbolji.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.najbolji,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.najbolji.akuzativ!.masculine.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.poklon.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.poklon,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.poklon.akuzativ.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: isSerbian
              ? NounsEkavian.covek.gender
              : NounsIjekavian.covjek.gender,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Znate_li_tog_ljubaznog_covjeka'),
          // Znate li tog ljubaznog čovjeka?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Znate li'),
            CaseSentencePart(
              displayValue: DemonstrativePronouns.taj.dictionary,
              isCorrectable: true,
              actualObject: DemonstrativePronouns.taj,
              grammarType: GrammarTypes.demonstrativePronoun,
              correctValues:
                  DemonstrativePronouns.taj.akuzativ!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.ljubazan.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.ljubazan,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.ljubazan.akuzativ!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: isSerbian
                  ? NounsEkavian.covek.dictionary
                  : NounsIjekavian.covjek.dictionary,
              isCorrectable: true,
              actualObject:
                  isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek,
              grammarType: GrammarTypes.noun,
              correctValues: isSerbian
                  ? NounsEkavian.covek.akuzativ.singular
                  : NounsIjekavian.covjek.akuzativ.singular,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.slon.gender,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Volim_hraniti_ove_azijske_slonove'),
          // Volim hraniti ove azijske slonove
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    isSerbian ? 'Volim da nahranili' : 'Volim hraniti'),
            CaseSentencePart(
              displayValue: PossessivePronounBank.svoj.dictionary,
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              grammarType: GrammarTypes.possessivePronoun,
              correctValues:
                  PossessivePronounBank.svoj.akuzativ!.masculine.plural,
            ),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.azijski.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.azijski,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.azijski.akuzativ!.masculine.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.slon.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.slon,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.slon.akuzativ.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Kupili_smo_novu_gitaru'),
// Kupili smo novu gitaru
          sentenceParts: [
            CaseSentencePart(displayValue: 'Kupili smo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              displayValue: AdjectiveBankGeneral.nov.dictionary,
              correctValues:
                  AdjectiveBankGeneral.nov.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.gitara,
              displayValue: NounBankGeneral.gitara.dictionary,
              correctValues: NounBankGeneral.gitara.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Svaku_vecer_citam_dobru_knjigu'),
// Svaku večer čitam dobru knjigu
          sentenceParts: [
            CaseSentencePart(
              displayValue:
                  isSerbian ? 'Svako veče čitam' : 'Svaku večer čitam',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dobri,
              displayValue: AdjectiveBankGeneral.dobri.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dobri.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.knjiga,
              displayValue: NounBankGeneral.knjiga.dictionary,
              correctValues: NounBankGeneral.knjiga.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Vidim_malog_psa_ispred_kuce'),
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
// Vidim malog psa ispred kuće
          sentenceParts: [
            CaseSentencePart(displayValue: 'Vidim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.genitiv!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pas,
              displayValue: NounBankGeneral.pas.dictionary,
              correctValues: NounBankGeneral.pas.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'ispred kuće'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Pozvali_smo_svoje_prijatelje_na_veceru'),
// Pozvali smo svoje prijatelje na večeru
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pozvali smo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.akuzativ!.masculine.plural,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.akuzativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'na večeru'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Za_dorucak_jedem_slatku_tortu'),
// Za doručak jedem slatku tortu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Za doručak jedem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.sladak,
              displayValue: AdjectiveBankGeneral.sladak.dictionary,
              correctValues:
                  AdjectiveBankGeneral.sladak.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.torta,
              displayValue: NounBankGeneral.torta.dictionary,
              correctValues: NounBankGeneral.torta.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Prodali_su_staru_kucu'),
// Prodali su staru kuću
          sentenceParts: [
            CaseSentencePart(displayValue: 'Prodali su'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.kuca,
              displayValue: NounBankGeneral.kuca.dictionary,
              correctValues: NounBankGeneral.kuca.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Posjetili_smo_velike_gradove'),
// Posjetili smo velike gradove
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Posetili smo' : 'Posjetili smo',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.velik,
              displayValue: AdjectiveBankGeneral.velik.dictionary,
              correctValues:
                  AdjectiveBankGeneral.velik.akuzativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.akuzativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
          translation: N.t('ex_Poznajem_tog_covjeka'),
          // Poznajem tog čovjeka/čoveka
          sentenceParts: [
            CaseSentencePart(displayValue: 'Poznajem tog'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_covjek_plural_is_ljudi'),
          translation: N.t('ex_Volim_upoznavati_nove_ljude'),
          // Volim upoznavati / Volim da upoznajem nove ljude
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    isSerbian ? 'Volim da upoznajem' : 'Volim upoznavati'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              displayValue: AdjectiveBankGeneral.nov.dictionary,
              correctValues:
                  AdjectiveBankGeneral.nov.akuzativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.akuzativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Vodim_djecu_u_skolu'),
          // Vodim djecu/decu u školu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Vodim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.akuzativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'u školu'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Volimo_nasu_djecu'),
          // Volimo našu djecu/decu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Volimo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.nas,
              displayValue: PossessivePronounBank.nas.dictionary,
              correctValues:
                  PossessivePronounBank.nas.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.akuzativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Cuvam_dijete_svoje_sestre'),
          // Čuvam dijete/dete svoje sestre
          sentenceParts: [
            CaseSentencePart(displayValue: 'Čuvam'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'svoje sestre'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Vidim_sretnu_djevojku'),
// Vidim sretnu/srećnu djevojku/devojku
          sentenceParts: [
            CaseSentencePart(displayValue: 'Vidim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _sretan,
              displayValue: _sretan.dictionary,
              correctValues: _sretan.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Stavi_knjigu_na_ovaj_stol'),
// Stavi knjigu na ovaj stol/sto
          sentenceParts: [
            CaseSentencePart(displayValue: 'Stavi knjigu na'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.ovaj,
              displayValue: PossessivePronounBank.ovaj.dictionary,
              correctValues:
                  PossessivePronounBank.ovaj.akuzativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _stol,
              displayValue: _stol.dictionary,
              correctValues: _stol.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
          translation: N.t('ex_Upoznao_sam_Srbina_iz_Novog_Sada'),
// Upoznao sam Srbina iz Novog Sada
          sentenceParts: [
            CaseSentencePart(displayValue: 'Upoznao sam'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbin,
              displayValue: NounBankGeneral.srbin.dictionary,
              correctValues: NounBankGeneral.srbin.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'iz Novog Sada'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
          translation: N.t('ex_Upoznali_smo_Hrvata_i_Srbijanku'),
// Upoznali smo Hrvata i Srbijanku
          sentenceParts: [
            CaseSentencePart(displayValue: 'Upoznali smo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvat,
              displayValue: NounBankGeneral.hrvat.dictionary,
              correctValues: NounBankGeneral.hrvat.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbijanka,
              displayValue: NounBankGeneral.srbijanka.dictionary,
              correctValues: NounBankGeneral.srbijanka.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Cekamo_proljece'),
// Čekamo proljeće/proleće
          sentenceParts: [
            CaseSentencePart(displayValue: 'Čekamo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _proljece,
              displayValue: _proljece.dictionary,
              correctValues: _proljece.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        if (!isSerbian)
          PANCombo(
            caseType: caseType, gender: Genders.Feminine, isPlural: false,
            isAnimate: false, translation: N.t('ex_Volim_njegovu_obitelj'),
// Volim njegovu obitelj
            sentenceParts: [
              CaseSentencePart(displayValue: 'Volim'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: PossessivePronounBank.njegov,
                displayValue: PossessivePronounBank.njegov.dictionary,
                correctValues:
                    PossessivePronounBank.njegov.akuzativ!.feminine!.singular,
                grammarType: GrammarTypes.possessivePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.akuzativ.singular,
                grammarType: GrammarTypes.noun,
              ),
            ],
          ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: true,
          isAnimate: false, translation: N.t('ex_Ne_volim_tuzne_filmove'),
// Ne volim tužne filmove
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne volim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.tuzan,
              displayValue: AdjectiveBankGeneral.tuzan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.tuzan.akuzativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(displayValue: 'filmove'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Trazim_drugo_mjesto'),
// Tražim drugo mjesto/mesto
          sentenceParts: [
            CaseSentencePart(displayValue: 'Tražim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.drug,
              displayValue: AdjectiveBankGeneral.drug.dictionary,
              correctValues:
                  AdjectiveBankGeneral.drug.akuzativ!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _mjesto,
              displayValue: _mjesto.dictionary,
              correctValues: _mjesto.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
          translation: N.t('ex_Ne_poznajem_onog_muskarca'),
// Ne poznajem onog muškarca
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne poznajem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.onaj,
              displayValue: DemonstrativePronouns.onaj.dictionary,
              correctValues:
                  DemonstrativePronouns.onaj.genitiv!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.muskarac,
              displayValue: NounBankGeneral.muskarac.dictionary,
              correctValues: NounBankGeneral.muskarac.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Kupujem_svaku_njegovu_knjigu'),
// Kupujem svaku njegovu knjigu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Kupujem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.svaki,
              displayValue: DemonstrativePronouns.svaki.dictionary,
              correctValues:
                  DemonstrativePronouns.svaki.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.njegov,
              displayValue: PossessivePronounBank.njegov.dictionary,
              correctValues:
                  PossessivePronounBank.njegov.akuzativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.knjiga,
              displayValue: NounBankGeneral.knjiga.dictionary,
              correctValues: NounBankGeneral.knjiga.akuzativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
      ];

  List<PANCombo> get personalPronouns => [
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Pogledaj_me_dobro'),
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pogledaj'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.ja.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ja.akuzativ.forms,
            ),
            CaseSentencePart(displayValue: 'dobro'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Volim_te_jako_puno'),
          // Volim te jako puno
          sentenceParts: [
            CaseSentencePart(displayValue: 'Volim'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.ti.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ti.akuzativ.forms,
            ),
            CaseSentencePart(displayValue: 'jako puno'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Poznajete_li_ga'),
          // Poznajete li ga?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Poznajete li'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.on.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.on.akuzativ.forms,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Jesi_li_je_vidio_jucer'),
          extraInfo: N.t('extrainfo_all_ona_aku_ok'),
          // Jesi li je vidio jučer?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Jesi li'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.ona.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ona.akuzativ.forms,
            ),
            CaseSentencePart(displayValue: isCroatian ? 'vidio' : 'video'),
            CaseSentencePart(displayValue: 'jučer?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Vidio_ju_je'),
          // Vidio ju je
          extraInfo: N.t('extrainfo_ona_aku_je_not_ok'),
          sentenceParts: [
            CaseSentencePart(displayValue: isCroatian ? 'Vidio' : 'Video'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.ona.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: ['nju', 'ju'],
            ),
            CaseSentencePart(displayValue: 'je?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Ne_gledaj_nas'),
          // Ne gledaj nas
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne gledaj'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.mi.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.mi.akuzativ.forms,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Ne_cujem_vas'),
          // Ne čujem vas
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne čujem '),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.vi.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.vi.akuzativ.forms,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Zelim_ih_kupiti'),
          // Želim ih kupiti
          sentenceParts: [
            CaseSentencePart(displayValue: 'Želim'),
            CaseSentencePart(
              displayValue: PersonalPronounWordBank.oni.dictionary,
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.oni.akuzativ.forms,
            ),
            CaseSentencePart(displayValue: 'kupiti'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_akuzativ_with_za'),
          translation: N.t('ex_Koja_je_vrsta_kreveta_prava_za_vas'),
          // Koja je vrsta kreveta prava za vas?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Koja je vrsta kreveta prava za'),
            CaseSentencePart(
                isCorrectable: true,
                actualObject: PersonalPronounWordBank.vi,
                displayValue: '',
                correctValues: PersonalPronounWordBank.vi.akuzativ.forms,
                grammarType: GrammarTypes.personalPronoun),
            CaseSentencePart(displayValue: '?')
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Cekam_te_ispred_kuce'),
// Čekam te ispred kuće
          sentenceParts: [
            CaseSentencePart(displayValue: 'Čekam'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              displayValue: PersonalPronounWordBank.ti.dictionary,
              correctValues: ['te'],
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'ispred kuće'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ovaj_poklon_je_za_nju'),
          extraInfo: N.t('extrainfo_akuzativ_with_za'),
// Ovaj poklon je za nju
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovaj poklon je za'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: ['nju'],
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Zovem_ih_svaki_dan'),
// Zovem ih svaki dan
          sentenceParts: [
            CaseSentencePart(displayValue: 'Zovem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: PersonalPronounWordBank.oni.dictionary,
              correctValues: ['ih'],
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'svaki dan'),
          ],
        ),
      ];

  List<PANCombo> get premium => [
        // Irregulars
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bolest.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Dobio_sam_bolest'),
          // Dobio sam bolest
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dobio sam'),
            CaseSentencePart(
              displayValue: NounBankGeneral.bolest.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.bolest,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.bolest.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounsIjekavian.covjek.gender,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Primijetio_sam_visokog_covjeka'),
          // Primijetio sam visokog čovjeka
          extraInfo: N.t('extrainfo_akusativ_for_male_animate'),
          sentenceParts: [
            CaseSentencePart(displayValue: 'Primijetio sam'),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.velik.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.velik,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.velik.genitiv!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: !isSerbian
                  ? NounsIjekavian.covjek.dictionary
                  : NounsEkavian.covek.dictionary,
              isCorrectable: true,
              actualObject:
                  !isSerbian ? NounsIjekavian.covjek : NounsEkavian.covek,
              grammarType: GrammarTypes.noun,
              correctValues: !isSerbian
                  ? NounsIjekavian.covjek.akuzativ.singular
                  : NounsEkavian.covek.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.macka.gender,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Video_sam_denisove_crne_macke'),
          // Vidio sam Denisove crne mačke
          sentenceParts: [
            CaseSentencePart(
                displayValue: this.isCroatian ? 'Vidio sam' : 'Video sam'),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.denisov.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.denisov,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.denisov.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.crni.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.crni,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.crni.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.macka.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.macka.akuzativ.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          translation: N.t('ex_To_je_poklon_za_Aninu_sestru'),
          // To je poklon za Aninu sestru
          gender: NounBankGeneral.sestra.gender,
          isPlural: false,
          isAnimate: true,
          sentenceParts: [
            CaseSentencePart(displayValue: 'To je poklon za'),
            CaseSentencePart(
              displayValue: AdjectiveBankGeneral.anin.dictionary,
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.anin,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.anin.akuzativ!.feminine!.singular,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.sestra.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.sestra.akuzativ.singular,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          translation: N.t('ex_Vidjeli_smo_lijepe_hrvatice_u_Hrvatskoj'),
          // Vidjeli smo lijepe Hrvatice u Hrvatskoj
          gender: NounBankGeneral.hrvatica.gender,
          isPlural: true,
          isAnimate: true,
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Videli smo' : 'Vidjeli smo'),
            CaseSentencePart(
              displayValue: isSerbian
                  ? AdjectivesEkavian.lep.dictionary
                  : AdjectivesIjekavian.lijep.dictionary,
              isCorrectable: true,
              actualObject:
                  isSerbian ? AdjectivesEkavian.lep : AdjectivesIjekavian.lijep,
              grammarType: GrammarTypes.adjective,
              correctValues: isSerbian
                  ? AdjectivesEkavian.lep.akuzativ!.feminine!.plural
                  : AdjectivesIjekavian.lijep.akuzativ!.feminine!.plural,
            ),
            CaseSentencePart(
              displayValue: NounBankGeneral.hrvatica.dictionary,
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvatica,
              grammarType: GrammarTypes.noun,
              correctValues: NounBankGeneral.hrvatica.akuzativ.plural,
            ),
            CaseSentencePart(displayValue: 'u Hrvatskoj'),
          ],
        ),
      ];
}
