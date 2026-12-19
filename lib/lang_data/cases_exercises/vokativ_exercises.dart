import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/ekavian/nouns_ekavian.dart';
import 'package:navika/lang_data/words/ijekavian/nouns_ijekavian.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/enums.dart';

class VokativExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Vok;

  VokativExercises(DialectType dialect) {
    this.isCroatian = dialect == DialectType.Croatia;
    this.isSerbian = dialect == DialectType.Serbia;
  }

  Noun get _covjek => isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek;
  Noun get _djeca => isSerbian ? NounsEkavian.deca : NounsIjekavian.djeca;
  Noun get _djevojka =>
      isSerbian ? NounsEkavian.devojka : NounsIjekavian.djevojka;
  Noun get _proljece =>
      isSerbian ? NounsEkavian.prolece : NounBankGeneral.proljece;

  List<PANCombo> get general => [
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.prijatelj.gender,
          isPlural: false,
          extraInfo: N.t('extrainfo_adj_after_noun_in_vokative'),
          isAnimate: false,
          translation: N.t('ex_Prijatelju_moj'),
          // Prijatelju moj!
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              isCorrectable: false,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.vokativ!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.gospodin.gender,
          isPlural: false,
          extraInfo: N.t('extrainfo_gospodin_is_very_irregular'),
          isAnimate: false,
          translation: N.t('ex_Hvala_Vam_gospodine'),
          // Hvala Vam, gospodine!
          sentenceParts: [
            CaseSentencePart(displayValue: 'Hvala Vam,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.gospodin,
              displayValue: NounBankGeneral.gospodin.dictionary,
              correctValues: NounBankGeneral.gospodin.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.karolina.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Karolina_budi_oprezna'),
          // Karolina, budi oprezna!
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.karolina,
              displayValue: NounBankGeneral.karolina.dictionary,
              correctValues: NounBankGeneral.karolina.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: ', budi oprezna!'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Dobro_jutro_majko_moja'),
          extraInfo: N.t('extrainfo_adj_after_noun_in_vokative'),
// Dobro jutro, majko moja
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dobro jutro,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.majka,
              displayValue: NounBankGeneral.majka.dictionary,
              correctValues: NounBankGeneral.majka.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.vokativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Volim_te_sestro'),
// Volim te, sestro
          sentenceParts: [
            CaseSentencePart(displayValue: 'Volim te,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              displayValue: NounBankGeneral.sestra.dictionary,
              correctValues: NounBankGeneral.sestra.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Dodi_ovamo_sine'),
// Dođi ovamo, sine
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dođi ovamo,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sin,
              displayValue: NounBankGeneral.sin.dictionary,
              correctValues: NounBankGeneral.sin.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Dobra_vecer_gospodice'),
// Dobra večer, gospođice
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Dobro veče,' : 'Dobra večer,',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.gospodica,
              displayValue: NounBankGeneral.gospodica.dictionary,
              correctValues: NounBankGeneral.gospodica.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Nedostajes_mi_brate'),
// Nedostaješ mi, brate
          sentenceParts: [
            CaseSentencePart(displayValue: 'Nedostaješ mi,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bratBraca,
              displayValue: NounBankGeneral.bratBraca.dictionary,
              correctValues: NounBankGeneral.bratBraca.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Hvala_vam_prijatelji_moji'),
          extraInfo: N.t('extrainfo_adj_after_noun_in_vokative'),
// Hvala vam, prijatelji moji
          sentenceParts: [
            CaseSentencePart(displayValue: 'Hvala vam,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.vokativ!.masculine.plural,
              grammarType: GrammarTypes.possessivePronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Vidimo_se_sutra_stari_prijatelju'),
// Vidimo se sutra, stari prijatelju
          sentenceParts: [
            CaseSentencePart(displayValue: 'Vidimo se sutra,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.vokativ!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Laku_noc_oce'),
// Laku noć, oče
          sentenceParts: [
            CaseSentencePart(displayValue: 'Laku noć,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.otac,
              displayValue: NounBankGeneral.otac.dictionary,
              correctValues: NounBankGeneral.otac.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Sretan_ti_rodendan_Ivane'),
// Sretan ti rođendan, Ivane
          sentenceParts: [
            CaseSentencePart(
              displayValue:
                  isSerbian ? 'Srećan ti rođendan,' : 'Sretan ti rođendan,',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.ivan,
              displayValue: NounBankGeneral.ivan.dictionary,
              correctValues: NounBankGeneral.ivan.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Oprosti_mi_ljubavi'),
// Oprosti mi, ljubavi
          sentenceParts: [
            CaseSentencePart(displayValue: 'Oprosti mi,'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.ljubav,
              displayValue: NounBankGeneral.ljubav.dictionary,
              correctValues: NounBankGeneral.ljubav.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Covjece_sto_radis'),
          // Čovječe/Čoveče, što/šta radiš?
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
                displayValue: isCroatian ? ', što radiš?' : ', šta radiš?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Djeco_vrijeme_je_za_spavanje'),
          // Djeco/Deco, vrijeme/vreme je za spavanje
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
                displayValue: isSerbian
                    ? ', vreme je za spavanje'
                    : ', vrijeme je za spavanje'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_covjek_plural_is_ljudi'),
          translation: N.t('ex_Dobri_ljudi_pomozite_nam'),
          // Dobri ljudi, pomozite nam!
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dobri'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: ', pomozite nam!'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Djeco_moja_volim_vas'),
          // Djeco/Deco moja, volim vas
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.vokativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(displayValue: ', volim vas'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Djevojko_kako_se_zoves'),
// Djevojko/Devojko, kako se zoveš?
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: ', kako se zoveš?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Dragi_Hrvati_i_Srbi_dobro_dosli'),
// Dragi Hrvati i Srbi, dobro došli!
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dragi'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvat,
              displayValue: NounBankGeneral.hrvat.dictionary,
              correctValues: NounBankGeneral.hrvat.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbin,
              displayValue: NounBankGeneral.srbin.dictionary,
              correctValues: NounBankGeneral.srbin.vokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: ', dobro došli!'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Proljece_vrati_nam_se'),
// Proljeće/Proleće, vrati nam se!
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _proljece,
              displayValue: _proljece.dictionary,
              correctValues: _proljece.vokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: ', vrati nam se!'),
          ],
        ),
        if (!isSerbian)
          PANCombo(
            caseType: caseType,
            gender: Genders.Feminine,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Draga_obitelji_hvala_vam_na_svemu'),
// Draga obitelji, hvala vam na svemu
            sentenceParts: [
              CaseSentencePart(displayValue: 'Draga'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.vokativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: ', hvala vam na svemu'),
            ],
          ),
      ];
}
