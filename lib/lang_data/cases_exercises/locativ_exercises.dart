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

class LokativExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Lok;

  LokativExercises(DialectType dialect) {
    this.isCroatian = dialect == DialectType.Croatia;
    this.isSerbian = dialect == DialectType.Serbia;
  }

  Noun get _covjek => isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek;
  Noun get _djeca => isSerbian ? NounsEkavian.deca : NounsIjekavian.djeca;
  Noun get _djevojka =>
      isSerbian ? NounsEkavian.devojka : NounsIjekavian.djevojka;
  Noun get _mjesto => isSerbian ? NounsEkavian.mesto : NounsIjekavian.mjesto;
  Noun get _proljece =>
      isSerbian ? NounsEkavian.prolece : NounBankGeneral.proljece;
  Noun get _stol => isSerbian ? NounsEkavian.stol : NounsIjekavian.stol;
  Adjective get _sretan =>
      isSerbian ? AdjectivesEkavian.srecan : AdjectiveBankGeneral.sretan;

  List<PANCombo> get general => [
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_O_cemu_govorite'),
          // O čemu govorite?
          sentenceParts: [
            CaseSentencePart(displayValue: 'O'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: isCroatian ? NounsIjekavian.sto : NounsEkavian.sta,
              displayValue: isCroatian
                  ? NounsIjekavian.sto.dictionary
                  : NounsEkavian.sta.dictionary,
              correctValues: isCroatian
                  ? NounsIjekavian.sto.lokativ.singular
                  : NounsEkavian.sta.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'govorite?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.grad.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_U_kojem_gradu_se_nalazite'),
          // U kojem gradu se nalazite?
          sentenceParts: [
            CaseSentencePart(displayValue: 'U'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.koji,
              displayValue: DemonstrativePronouns.koji.dictionary,
              correctValues:
                  DemonstrativePronouns.koji.lokativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'se nalazite?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.jezero.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Zivite_li_u_malom_selu_ili_u_velikom_gradu'),
          // Živite li u malom selu ili u velikom gradu?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Živite li u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.lokativ!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.selo,
              displayValue: NounBankGeneral.selo.dictionary,
              correctValues: NounBankGeneral.selo.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'ili u velikom gradu?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.jezero.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Volim_plivati_u_toplim_jezerima'),
          // Volim plivati u toplim jezerima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Volim plivati u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.topao,
              displayValue: AdjectiveBankGeneral.topao.dictionary,
              correctValues: AdjectiveBankGeneral.topao.lokativ!.neuter!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.jezero,
              displayValue: NounBankGeneral.jezero.dictionary,
              correctValues: NounBankGeneral.jezero.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.ruka.gender,
          isPlural: false,
          translation: N.t('ex_Sto_ti_je_u_desnoj_ruci'),
          // Što/Šta ti je u desnoj ruci?
          sentenceParts: [
            CaseSentencePart(displayValue: isCroatian ? 'Što' : 'Šta'),
            CaseSentencePart(displayValue: 'ti je u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.desni,
              displayValue: AdjectiveBankGeneral.desni.dictionary,
              correctValues:
                  AdjectiveBankGeneral.desni.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.ruka,
              displayValue: NounBankGeneral.ruka.dictionary,
              correctValues: NounBankGeneral.ruka.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
          isAnimate: false,
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.ruka.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Prodaju_burek_po_balkanskim_pekarama'),
          // Prodaju burek po balkanskim pekarama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Prodaju burek po'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.balkanski,
              displayValue: AdjectiveBankGeneral.balkanski.dictionary,
              correctValues:
                  AdjectiveBankGeneral.balkanski.lokativ!.feminine!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pekara,
              displayValue: NounBankGeneral.pekara.dictionary,
              correctValues: NounBankGeneral.pekara.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.krevet.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Macka_spava_na_starom_krevetu'),
          // Mačka spava na starom krevetu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Mačka spava na'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.lokativ!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.krevet,
              displayValue: NounBankGeneral.krevet.dictionary,
              correctValues: NounBankGeneral.krevet.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.pas.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Govorimo_o_malim_psima'),
          // Govorimo o malim psima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Govorimo o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.lokativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pas,
              displayValue: NounBankGeneral.pas.dictionary,
              correctValues: NounBankGeneral.pas.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Zivimo_u_maloj_kuci'),
// Živimo u maloj kući
          sentenceParts: [
            CaseSentencePart(displayValue: 'Živimo u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.kuca,
              displayValue: NounBankGeneral.kuca.dictionary,
              correctValues: NounBankGeneral.kuca.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Radim_u_velikoj_bolnici'),
// Radim u velikoj bolnici
          sentenceParts: [
            CaseSentencePart(displayValue: 'Radim u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.velik,
              displayValue: AdjectiveBankGeneral.velik.dictionary,
              correctValues:
                  AdjectiveBankGeneral.velik.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bolnica,
              displayValue: NounBankGeneral.bolnica.dictionary,
              correctValues: NounBankGeneral.bolnica.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Sjedimo_u_staroj_pekari'),
// Sjedimo u staroj pekari
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Sedimo u' : 'Sjedimo u',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pekara,
              displayValue: NounBankGeneral.pekara.dictionary,
              correctValues: NounBankGeneral.pekara.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Razgovarali_smo_o_novoj_knjizi'),
// Razgovarali smo o novoj knjizi
          sentenceParts: [
            CaseSentencePart(displayValue: 'Razgovarali smo o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              displayValue: AdjectiveBankGeneral.nov.dictionary,
              correctValues:
                  AdjectiveBankGeneral.nov.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.knjiga,
              displayValue: NounBankGeneral.knjiga.dictionary,
              correctValues: NounBankGeneral.knjiga.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Brodovi_plove_po_hladnom_moru'),
// Brodovi plove po hladnom moru
          sentenceParts: [
            CaseSentencePart(displayValue: 'Brodovi plove po'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.hladan,
              displayValue: AdjectiveBankGeneral.hladan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.hladan.lokativ!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.more,
              displayValue: NounBankGeneral.more.dictionary,
              correctValues: NounBankGeneral.more.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Sanjam_o_dugom_ljetu'),
// Sanjam o dugom ljetu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sanjam o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dugi,
              displayValue: AdjectiveBankGeneral.dugi.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dugi.lokativ!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject:
                  isSerbian ? NounsEkavian.leto : NounsIjekavian.ljeto,
              displayValue: isSerbian
                  ? NounsEkavian.leto.dictionary
                  : NounsIjekavian.ljeto.dictionary,
              correctValues: isSerbian
                  ? NounsEkavian.leto.lokativ.singular
                  : NounsIjekavian.ljeto.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_On_pise_o_balkanskim_gradovima'),
// On piše o balkanskim gradovima
          sentenceParts: [
            CaseSentencePart(displayValue: 'On piše o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.balkanski,
              displayValue: AdjectiveBankGeneral.balkanski.dictionary,
              correctValues:
                  AdjectiveBankGeneral.balkanski.lokativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Pricali_smo_o_tom_covjeku'),
          // Pričali smo o tom čovjeku/čoveku
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pričali smo o tom'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.lokativ.singular,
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
          translation: N.t('ex_Ova_prica_govori_o_ljudima_iz_naseg_sela'),
          // Ova priča govori o ljudima iz našeg sela
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ova priča govori o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'iz našeg sela'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Uvijek_prica_o_svojoj_djeci'),
          // Uvijek/Uvek priča o svojoj djeci/deci
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Uvek priča o' : 'Uvijek priča o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Brinemo_se_o_djetetu'),
          // Brinemo se o djetetu / Brinemo o detetu
          sentenceParts: [
            CaseSentencePart(
                displayValue: isSerbian ? 'Brinemo o' : 'Brinemo se o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Knjiga_je_na_vasem_stolu'),
// Knjiga je na vašem stolu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Knjiga je na'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.vas,
              displayValue: PossessivePronounBank.vas.dictionary,
              correctValues:
                  PossessivePronounBank.vas.lokativ!.masculine.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _stol,
              displayValue: _stol.dictionary,
              correctValues: _stol.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Zivimo_u_malom_mjestu'),
// Živimo u malom mjestu/mestu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Živimo u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.lokativ!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _mjesto,
              displayValue: _mjesto.dictionary,
              correctValues: _mjesto.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Razgovaramo_o_njegovoj_djevojci'),
// Razgovaramo o njegovoj djevojci/devojci
          sentenceParts: [
            CaseSentencePart(displayValue: 'Razgovaramo o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.njegov,
              displayValue: PossessivePronounBank.njegov.dictionary,
              correctValues:
                  PossessivePronounBank.njegov.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Sanjam_o_proljecu'),
// Sanjam o proljeću/proleću
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sanjam o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _proljece,
              displayValue: _proljece.dictionary,
              correctValues: _proljece.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        if (!isSerbian)
          PANCombo(
            caseType: caseType,
            gender: Genders.Feminine,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Film_govori_o_sretnoj_obitelji'),
// Film govori o sretnoj obitelji
            sentenceParts: [
              CaseSentencePart(displayValue: 'Film govori o'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: _sretan,
                displayValue: _sretan.dictionary,
                correctValues: _sretan.lokativ!.feminine!.singular,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.lokativ.singular,
                grammarType: GrammarTypes.noun,
              ),
            ],
          ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ova_pjesma_govori_o_tuznom_muskarcu'),
// Ova pjesma/pesma govori o tužnom muškarcu
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    isSerbian ? 'Ova pesma govori o' : 'Ova pjesma govori o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.tuzan,
              displayValue: AdjectiveBankGeneral.tuzan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.tuzan.lokativ!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.muskarac,
              displayValue: NounBankGeneral.muskarac.dictionary,
              correctValues: NounBankGeneral.muskarac.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_U_svakom_gradu_ima_dobrih_ljudi'),
// U svakom gradu ima dobrih ljudi
          sentenceParts: [
            CaseSentencePart(displayValue: 'U'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.svaki,
              displayValue: DemonstrativePronouns.svaki.dictionary,
              correctValues:
                  DemonstrativePronouns.svaki.lokativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.lokativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'ima dobrih ljudi'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Citao_sam_o_Srbijankama_i_Hrvaticama'),
// Čitao sam o Srbijankama i Hrvaticama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Čitao sam o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbijanka,
              displayValue: NounBankGeneral.srbijanka.dictionary,
              correctValues: NounBankGeneral.srbijanka.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvatica,
              displayValue: NounBankGeneral.hrvatica.dictionary,
              correctValues: NounBankGeneral.hrvatica.lokativ.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Zivim_u_njihovoj_kuci'),
          // Živim u njihovoj kući
          sentenceParts: [
            CaseSentencePart(displayValue: 'Živim u'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.njihov,
              displayValue: PossessivePronounBank.njihov.dictionary,
              correctValues:
                  PossessivePronounBank.njihov.lokativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.kuca,
              displayValue: NounBankGeneral.kuca.dictionary,
              correctValues: NounBankGeneral.kuca.lokativ.singular,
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
          translation: N.t('ex_Ne_pricaj_o_meni_molim_te'),
          // Ne pričaj o meni, molim te
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne pričaj o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              displayValue: PersonalPronounWordBank.ja.dictionary,
              correctValues: PersonalPronounWordBank.ja.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: ', molim te'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Jucer_su_pricali_o_tebi'),
          // Jučer su pričali o tebi
          sentenceParts: [
            CaseSentencePart(displayValue: 'Jučer su pričali o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              displayValue: PersonalPronounWordBank.ti.dictionary,
              correctValues: PersonalPronounWordBank.ti.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('Po njemu se isplati kupiti'),
          // Po njemu se isplati kupiti
          sentenceParts: [
            CaseSentencePart(displayValue: 'Po'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              displayValue: PersonalPronounWordBank.on.dictionary,
              correctValues: PersonalPronounWordBank.on.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'isplati kupiti'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Govorimo_o_njoj'),
          // Govorimo o njoj
          sentenceParts: [
            CaseSentencePart(displayValue: 'Govorimo o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: PersonalPronounWordBank.ona.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Ona_ide_prema_nama'),
          // Ona ide prema nama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ona ide prema'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              displayValue: PersonalPronounWordBank.mi.dictionary,
              correctValues: PersonalPronounWordBank.mi.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Vas_pas_se_naginje_prema_vama'),
          // Vaš pas se naginje prema vama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Vaš pas se naginje prema'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              displayValue: PersonalPronounWordBank.vi.dictionary,
              correctValues: PersonalPronounWordBank.vi.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Zivotinje_su_svjesne_kretanja_prema_njima'),
          // Životinje su svjesne kretanja prema njima
          sentenceParts: [
            CaseSentencePart(
                displayValue: 'Životinje su svjesne kretanja prema'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: PersonalPronounWordBank.oni.dictionary,
              correctValues: PersonalPronounWordBank.oni.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Stalno_mislim_o_njemu'),
// Stalno mislim o njemu
          sentenceParts: [
            CaseSentencePart(displayValue: 'Stalno mislim o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              displayValue: PersonalPronounWordBank.on.dictionary,
              correctValues: PersonalPronounWordBank.on.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Svi_pricaju_o_vama'),
// Svi pričaju o vama
          sentenceParts: [
            CaseSentencePart(displayValue: 'Svi pričaju o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              displayValue: PersonalPronounWordBank.vi.dictionary,
              correctValues: PersonalPronounWordBank.vi.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Ne_znam_nista_o_njima'),
// Ne znam ništa o njima
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne znam ništa o'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: PersonalPronounWordBank.oni.dictionary,
              correctValues: PersonalPronounWordBank.oni.lokativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
      ];

  List<PANCombo> get premium => [
        // TODO: Possesives
        //// TODO: Nationality nouns
      ];
}
