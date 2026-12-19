import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/demonstrative_pronouns.dart';
import 'package:navika/lang_data/words/ekavian/adjectives_ekavian.dart';
import 'package:navika/lang_data/words/ekavian/nouns_ekavian.dart';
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

class InstrumentalExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Ins;

  InstrumentalExercises(DialectType dialect) {
    this.isCroatian = dialect == DialectType.Croatia;
    this.isSerbian = dialect == DialectType.Serbia;
  }

  Noun get _covjek => isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek;
  Noun get _djeca => isSerbian ? NounsEkavian.deca : NounsIjekavian.djeca;
  Noun get _djevojka =>
      isSerbian ? NounsEkavian.devojka : NounsIjekavian.djevojka;
  Noun get _stol => isSerbian ? NounsEkavian.stol : NounsIjekavian.stol;
  Adjective get _sretan =>
      isSerbian ? AdjectivesEkavian.srecan : AdjectiveBankGeneral.sretan;

  List<PANCombo> get general => [
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Sa_cime_treba_uzimati_vitamine'),
          // Sa čime treba uzimati vitamine?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: isCroatian ? NounsIjekavian.sto : NounsEkavian.sta,
              displayValue: isCroatian
                  ? NounsIjekavian.sto.dictionary
                  : NounsEkavian.sta.dictionary,
              correctValues: isCroatian
                  ? NounsIjekavian.sto.instrumental.singular
                  : NounsEkavian.sta.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'treba uzimati vitamine?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.meso.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Sviđa_mi_se_burek_s_dobrim_mesom'),
          // Sviđa mi se burek s dobrim mesom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sviđa mi se burek s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dobri,
              displayValue: AdjectiveBankGeneral.dobri.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dobri.instrumental!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.meso,
              displayValue: NounBankGeneral.meso.dictionary,
              correctValues: NounBankGeneral.meso.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.pivo.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Krenuli_smo_s_nekim_pivima'),
          // Krenuli smo s nekim pivima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Krenuli smo s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.neki,
              displayValue: AdjectiveBankGeneral.neki.dictionary,
              correctValues:
                  AdjectiveBankGeneral.neki.instrumental!.neuter!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pivo,
              displayValue: NounBankGeneral.pivo.dictionary,
              correctValues: NounBankGeneral.pivo.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.sestra.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Moram_ici_sa_svojom_sestrom'),
          // Moram ići sa svojom sestrom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Moram ići sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              displayValue: NounBankGeneral.sestra.dictionary,
              correctValues: NounBankGeneral.sestra.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.macka.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Cesto_secem_sa_svojim_crnim_mackama'),
          // Često šećem sa svojim crnim mačkama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Često šećem sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.instrumental!.feminine!.plural,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.crni,
              displayValue: AdjectiveBankGeneral.crni.dictionary,
              correctValues:
                  AdjectiveBankGeneral.crni.instrumental!.feminine!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              displayValue: NounBankGeneral.macka.dictionary,
              correctValues: NounBankGeneral.macka.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.ruka.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Sto_ti_je_s_rukama'),
          // Što/Šta ti je s rukama?
          sentenceParts: [
            CaseSentencePart(displayValue: isCroatian ? 'Što' : 'Šta'),
            CaseSentencePart(displayValue: 'ti je s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.ruka,
              displayValue: NounBankGeneral.ruka.dictionary,
              correctValues: NounBankGeneral.ruka.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bicikl.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Na_posao_putujem_svojim_brzim_biciklom'),
          // Na posao putujem svojim brzim biciklom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Na posao putujem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.instrumental!.masculine.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.brzi,
              displayValue: AdjectiveBankGeneral.brzi.dictionary,
              correctValues:
                  AdjectiveBankGeneral.brzi.instrumental!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bicikl,
              displayValue: NounBankGeneral.bicikl.dictionary,
              correctValues: NounBankGeneral.bicikl.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.krevet.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Imaju_sobu_s_malim_krevetima'),
          // Imaju sobu s malim krevetima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Imaju sobu s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.instrumental!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.krevet,
              displayValue: NounBankGeneral.krevet.dictionary,
              correctValues: NounBankGeneral.krevet.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Igram_se_s_malim_psom'),
// Igram se s malim psom
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Igram se sa' : 'Igram se s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.instrumental!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pas,
              displayValue: NounBankGeneral.pas.dictionary,
              correctValues: NounBankGeneral.pas.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Razgovaram_sa_svojom_majkom'),
// Razgovaram sa svojom majkom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Razgovaram sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.majka,
              displayValue: NounBankGeneral.majka.dictionary,
              correctValues: NounBankGeneral.majka.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Putovali_smo_s_dobrim_prijateljima'),
// Putovali smo s dobrim prijateljima
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Putovali smo sa' : 'Putovali smo s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dobri,
              displayValue: AdjectiveBankGeneral.dobri.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dobri.instrumental!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Ptice_lete_nad_velikim_gradom'),
// Ptice lete nad velikim gradom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ptice lete nad'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.velik,
              displayValue: AdjectiveBankGeneral.velik.dictionary,
              correctValues:
                  AdjectiveBankGeneral.velik.instrumental!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Pisem_desnom_rukom'),
// Pišem desnom rukom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pišem'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.desni,
              displayValue: AdjectiveBankGeneral.desni.dictionary,
              correctValues:
                  AdjectiveBankGeneral.desni.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.ruka,
              displayValue: NounBankGeneral.ruka.dictionary,
              correctValues: NounBankGeneral.ruka.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Narucila_sam_sendvic_s_hladnim_mesom'),
// Naručila sam sendvič s hladnim mesom
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian
                  ? 'Naručila sam sendvič sa'
                  : 'Naručila sam sendvič s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.hladan,
              displayValue: AdjectiveBankGeneral.hladan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.hladan.instrumental!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.meso,
              displayValue: NounBankGeneral.meso.dictionary,
              correctValues: NounBankGeneral.meso.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Macka_spava_pod_novim_krevetom'),
// Mačka spava pod novim krevetom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Mačka spava pod'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              displayValue: AdjectiveBankGeneral.nov.dictionary,
              correctValues:
                  AdjectiveBankGeneral.nov.instrumental!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.krevet,
              displayValue: NounBankGeneral.krevet.dictionary,
              correctValues: NounBankGeneral.krevet.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Razgovarao_sam_s_tim_covjekom'),
          // Razgovarao sam s(a) tim čovjekom/čovekom
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian
                    ? 'Razgovarao sam sa tim'
                    : 'Razgovarao sam s tim'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.instrumental.singular,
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
          translation: N.t('ex_Volim_raditi_s_ljudima'),
          // Volim raditi s ljudima / Volim da radim sa ljudima
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    isSerbian ? 'Volim da radim sa' : 'Volim raditi s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.instrumental.plural,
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
          translation: N.t('ex_Idemo_na_more_s_djecom'),
          // Idemo na more s djecom / sa decom
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    isSerbian ? 'Idemo na more sa' : 'Idemo na more s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.instrumental.plural,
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
          translation: N.t('ex_Zadovoljni_smo_nasom_djecom'),
          // Zadovoljni smo našom djecom/decom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Zadovoljni smo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.nas,
              displayValue: PossessivePronounBank.nas.dictionary,
              correctValues:
                  PossessivePronounBank.nas.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Razgovaram_s_onom_djevojkom'),
// Razgovaram s/sa onom djevojkom/devojkom
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Razgovaram sa' : 'Razgovaram s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.onaj,
              displayValue: DemonstrativePronouns.onaj.dictionary,
              correctValues:
                  DemonstrativePronouns.onaj.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Radim_s_Hrvatom_i_Srbinom'),
// Radim s/sa Hrvatom i Srbinom
          sentenceParts: [
            CaseSentencePart(displayValue: isSerbian ? 'Radim sa' : 'Radim s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvat,
              displayValue: NounBankGeneral.hrvat.dictionary,
              correctValues: NounBankGeneral.hrvat.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbin,
              displayValue: NounBankGeneral.srbin.dictionary,
              correctValues: NounBankGeneral.srbin.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Sjedimo_za_drugim_stolom'),
// Sjedimo/Sedimo za drugim stolom
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Sedimo za' : 'Sjedimo za'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.drug,
              displayValue: AdjectiveBankGeneral.drug.dictionary,
              correctValues:
                  AdjectiveBankGeneral.drug.instrumental!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _stol,
              displayValue: _stol.dictionary,
              correctValues: _stol.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        if (!isSerbian)
          PANCombo(
            caseType: caseType, gender: Genders.Feminine, isPlural: false,
            isAnimate: false, translation: N.t('ex_Rucam_sa_svojom_obitelji'),
// Ručam sa svojom obitelji
            sentenceParts: [
              CaseSentencePart(displayValue: 'Ručam sa'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: PossessivePronounBank.svoj,
                displayValue: PossessivePronounBank.svoj.dictionary,
                correctValues:
                    PossessivePronounBank.svoj.instrumental!.feminine!.singular,
                grammarType: GrammarTypes.possessivePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.instrumental.singular,
                grammarType: GrammarTypes.noun,
              ),
            ],
          ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: true,
          isAnimate: true, translation: N.t('ex_Putujem_sa_sretnim_Balkancima'),
// Putujem sa sretnim/srećnim Balkancima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Putujem sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _sretan,
              displayValue: _sretan.dictionary,
              correctValues: _sretan.instrumental!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.balkanac,
              displayValue: NounBankGeneral.balkanac.dictionary,
              correctValues: NounBankGeneral.balkanac.instrumental.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Pas_trci_za_tim_muskarcem'),
// Pas trči za tim muškarcem
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pas trči za'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.taj,
              displayValue: DemonstrativePronouns.taj.dictionary,
              correctValues:
                  DemonstrativePronouns.taj.instrumental!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.muskarac,
              displayValue: NounBankGeneral.muskarac.dictionary,
              correctValues: NounBankGeneral.muskarac.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Secem_s_tvojom_sestrom'),
// Šećem s/sa tvojom sestrom
          sentenceParts: [
            CaseSentencePart(displayValue: isSerbian ? 'Šetam sa' : 'Šećem s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.tvoj,
              displayValue: PossessivePronounBank.tvoj.dictionary,
              correctValues:
                  PossessivePronounBank.tvoj.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              displayValue: NounBankGeneral.sestra.dictionary,
              correctValues: NounBankGeneral.sestra.instrumental.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Igram_se_s_njezinom_mackom'),
// Igram se s/sa njezinom mačkom
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Igram se sa' : 'Igram se s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.njezin,
              displayValue: PossessivePronounBank.njezin.dictionary,
              correctValues:
                  PossessivePronounBank.njezin.instrumental!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              displayValue: NounBankGeneral.macka.dictionary,
              correctValues: NounBankGeneral.macka.instrumental.singular,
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
          isAnimate: false,
          translation: N.t('ex_Pođi_sa_mnom'),
          // Pođi sa mnom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pođi sa'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              displayValue: PersonalPronounWordBank.ja.dictionary,
              correctValues: PersonalPronounWordBank.ja.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Rucat_cu_s_tobom'),
          // Ručat ću s tobom
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ručat ću s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              displayValue: PersonalPronounWordBank.ti.dictionary,
              correctValues: PersonalPronounWordBank.ti.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Imao_sam_osobno_jednu_situaciju_s_njim'),
          // Imao sam osobno jednu situaciju s njim
          sentenceParts: [
            CaseSentencePart(displayValue: 'Imao sam osobno jednu situaciju s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              displayValue: PersonalPronounWordBank.on.dictionary,
              correctValues: PersonalPronounWordBank.on.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Dosla_je_nova_godina_a_s_njom_i_novi_trendovi'),
          // Došla je nova godina, a s njom i novi trendovi
          sentenceParts: [
            CaseSentencePart(displayValue: 'Došla je nova godina, a s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: PersonalPronounWordBank.ona.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'i novi trendovi'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Razgovarajte_s_nama'),
          // Razgovarajte s nama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Razgovarajte s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              displayValue: PersonalPronounWordBank.mi.dictionary,
              correctValues: PersonalPronounWordBank.mi.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Sretan_sam_sto_sam_danas_s_vama'),
          // Sretan sam što/šta sam danas s vama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sretan sam'),
            CaseSentencePart(displayValue: isCroatian ? 'što' : 'šta'),
            CaseSentencePart(displayValue: 'sam danas s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              displayValue: PersonalPronounWordBank.vi.dictionary,
              correctValues: PersonalPronounWordBank.vi.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Doznali_smo_sto_je_s_njima'),
          // Doznali smo što/šta je s njima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Doznali smo'),
            CaseSentencePart(displayValue: isCroatian ? 'što' : 'šta'),
            CaseSentencePart(displayValue: 'je s'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: PersonalPronounWordBank.oni.dictionary,
              correctValues: PersonalPronounWordBank.oni.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Idem_u_kino_s_njom'),
// Idem u kino s njom
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Idem u bioskop sa' : 'Idem u kino s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: PersonalPronounWordBank.ona.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Djeca_se_igraju_s_nama'),
// Djeca se igraju s nama
          sentenceParts: [
            CaseSentencePart(
              displayValue:
                  isSerbian ? 'Deca se igraju sa' : 'Djeca se igraju s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              displayValue: PersonalPronounWordBank.mi.dictionary,
              correctValues: PersonalPronounWordBank.mi.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Slazem_se_s_tobom'),
// Slažem se s tobom
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Slažem se sa' : 'Slažem se s',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              displayValue: PersonalPronounWordBank.ti.dictionary,
              correctValues: PersonalPronounWordBank.ti.instrumental.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
      ];

  List<PANCombo> get premium => [
        // TODO: Possesives

// TODO: Nationality nouns
      ];
}
