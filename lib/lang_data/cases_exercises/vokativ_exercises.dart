import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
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
      ];
}
