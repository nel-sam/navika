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

class GenitivExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Gen;

  GenitivExercises(DialectType dialect) {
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
          translation: N.t('ex_Sport_je_jedino_bez_cega_ne_mozemo'),
          // Sport je jedino bez čega ne možemo.
          sentenceParts: [
            CaseSentencePart(displayValue: 'Sport je jedino bez'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: isCroatian ? NounsIjekavian.sto : NounsEkavian.sta,
              displayValue: isCroatian
                  ? NounsIjekavian.sto.dictionary
                  : NounsEkavian.sta.dictionary,
              correctValues: isCroatian
                  ? NounsIjekavian.sto.genitiv.singular
                  : NounsEkavian.sta.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'ne možemo'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.grad.gender,
          isPlural: false,
          translation: N.t('ex_Idemo_prema_centru_grada'),
          // Idemo prema centru grada
          sentenceParts: [
            CaseSentencePart(displayValue: 'Idemo prema centru'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
          isAnimate: false,
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.knjiga.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Ovo_mi_je_jedna_od_najboljih_knjiga'),
          // Ovo mi je jedna od najboljih knjiga
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo mi je jedna od'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.najbolji,
              displayValue: AdjectiveBankGeneral.najbolji.dictionary,
              correctValues:
                  AdjectiveBankGeneral.najbolji.genitiv!.feminine!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.knjiga,
              displayValue: NounBankGeneral.knjiga.dictionary,
              correctValues: NounBankGeneral.knjiga.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.telefon.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Kupit_cu_5_boljih_telefona'),
          // Kupit ću 5 boljih telefona
          sentenceParts: [
            CaseSentencePart(displayValue: 'Kupit ću 5'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.bolji,
              displayValue: AdjectiveBankGeneral.bolji.dictionary,
              correctValues:
                  AdjectiveBankGeneral.bolji.genitiv!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.telefon,
              displayValue: NounBankGeneral.telefon.dictionary,
              correctValues: NounBankGeneral.telefon.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.otac.gender,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ja_sam_iza_oca'),
          // Ja sam iza oca
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ja sam iza'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.otac,
              displayValue: NounBankGeneral.otac.dictionary,
              correctValues: NounBankGeneral.otac.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.krevet.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Koja_je_vrsta_kreveta_prava_za_vas'),
          // Koja je vrsta kreveta prava za vas?
          sentenceParts: [
            CaseSentencePart(displayValue: 'Koja je vrsta'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.krevet,
              displayValue: NounBankGeneral.krevet.dictionary,
              correctValues: NounBankGeneral.krevet.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'prava za vas?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Mogu_li_dobiti_malo_te_slatke_torte'),
          // Mogu li dobiti malo te slatke torte?
          sentenceParts: [
            CaseSentencePart(displayValue: "Mogu li dobiti malo"),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.taj,
              displayValue: '',
              correctValues:
                  DemonstrativePronouns.taj.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.sladak,
              displayValue: AdjectiveBankGeneral.sladak.dictionary,
              correctValues:
                  AdjectiveBankGeneral.sladak.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.torta,
              displayValue: NounBankGeneral.torta.dictionary,
              correctValues: NounBankGeneral.torta.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: "?"),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.pravilo.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Ova_skola_nema_stroga_pravila'),
          // Ova škola nema stroga pravila
          sentenceParts: [
            CaseSentencePart(displayValue: "Ova škola nema"),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.strogi,
              displayValue: AdjectiveBankGeneral.strogi.dictionary,
              correctValues:
                  AdjectiveBankGeneral.strogi.genitiv!.neuter!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pravilo,
              displayValue: NounBankGeneral.pravilo.dictionary,
              correctValues: NounBankGeneral.pravilo.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.more.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Pretvorilo_se_jedno_od_najvecih_mora'),
          // Pretvorilo se jedno od najvećih mora
          sentenceParts: [
            CaseSentencePart(displayValue: "Pretvorilo se jedno od"),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.najveci,
              displayValue: AdjectiveBankGeneral.najveci.dictionary,
              correctValues:
                  AdjectiveBankGeneral.najveci.genitiv!.neuter!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.more,
              displayValue: NounBankGeneral.more.dictionary,
              correctValues: NounBankGeneral.more.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Zivim_blizu_velike_bolnice'),
// Živim blizu velike bolnice
          sentenceParts: [
            CaseSentencePart(displayValue: 'Živim blizu'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.velik,
              displayValue: AdjectiveBankGeneral.velik.dictionary,
              correctValues:
                  AdjectiveBankGeneral.velik.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bolnica,
              displayValue: NounBankGeneral.bolnica.dictionary,
              correctValues: NounBankGeneral.bolnica.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Na_stolu_je_casa_hladnog_piva'),
// Na stolu je čaša hladnog piva
          sentenceParts: [
            CaseSentencePart(displayValue: 'Na stolu je čaša'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.hladan,
              displayValue: AdjectiveBankGeneral.hladan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.hladan.genitiv!.neuter!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pivo,
              displayValue: NounBankGeneral.pivo.dictionary,
              correctValues: NounBankGeneral.pivo.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ne_mogu_spavati_bez_svoje_macke'),
// Ne mogu spavati bez svoje mačke
          sentenceParts: [
            CaseSentencePart(
              displayValue:
                  isSerbian ? 'Ne mogu da spavam bez' : 'Ne mogu spavati bez',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.svoj,
              displayValue: PossessivePronounBank.svoj.dictionary,
              correctValues:
                  PossessivePronounBank.svoj.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              displayValue: NounBankGeneral.macka.dictionary,
              correctValues: NounBankGeneral.macka.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Izasla_je_iz_stare_kuce'),
// Izašla je iz stare kuće
          sentenceParts: [
            CaseSentencePart(displayValue: 'Izašla je iz'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.kuca,
              displayValue: NounBankGeneral.kuca.dictionary,
              correctValues: NounBankGeneral.kuca.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ovo_je_soba_moje_sestre'),
// Ovo je soba moje sestre
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo je soba'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              displayValue: NounBankGeneral.sestra.dictionary,
              correctValues: NounBankGeneral.sestra.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Imam_mnogo_dobrih_prijatelja'),
// Imam mnogo dobrih prijatelja
          sentenceParts: [
            CaseSentencePart(displayValue: 'Imam mnogo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dobri,
              displayValue: AdjectiveBankGeneral.dobri.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dobri.genitiv!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Nakon_duge_zime_dolazi_proljece'),
// Nakon duge zime dolazi proljeće
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Posle' : 'Nakon',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.dugi,
              displayValue: AdjectiveBankGeneral.dugi.dictionary,
              correctValues:
                  AdjectiveBankGeneral.dugi.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.zima,
              displayValue: NounBankGeneral.zima.dictionary,
              correctValues: NounBankGeneral.zima.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              displayValue: isSerbian ? 'dolazi proleće' : 'dolazi proljeće',
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ovo_je_kuca_tog_covjeka'),
          // Ovo je kuća tog čovjeka/čoveka
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo je kuća tog'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.genitiv.singular,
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
          translation: N.t('ex_U_gradu_je_bilo_mnogo_ljudi'),
          // U gradu je bilo mnogo ljudi
          sentenceParts: [
            CaseSentencePart(displayValue: 'U gradu je bilo mnogo'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.genitiv.plural,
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
          translation: N.t('ex_Ovo_su_igracke_moje_djece'),
          // Ovo su igračke moje djece/dece
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo su igračke'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.genitiv.plural,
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
          translation: N.t('ex_Oni_jos_nemaju_djece'),
          // Oni još nemaju djece/dece
          sentenceParts: [
            CaseSentencePart(displayValue: 'Oni još nemaju'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ime_djeteta_je_Marko'),
          // Ime djeteta/deteta je Marko
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ime'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je Marko'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_U_autobusu_nema_mjesta'),
// U autobusu nema mjesta/mesta
          sentenceParts: [
            CaseSentencePart(displayValue: 'U autobusu nema'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _mjesto,
              displayValue: _mjesto.dictionary,
              correctValues: _mjesto.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Ovo_je_auto_njegove_djevojke'),
// Ovo je auto njegove djevojke/devojke
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo je auto'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.njegov,
              displayValue: PossessivePronounBank.njegov.dictionary,
              correctValues:
                  PossessivePronounBank.njegov.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Pas_spava_ispod_naseg_stola'),
// Pas spava ispod našeg stola
          sentenceParts: [
            CaseSentencePart(displayValue: 'Pas spava ispod'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.nas,
              displayValue: PossessivePronounBank.nas.dictionary,
              correctValues:
                  PossessivePronounBank.nas.genitiv!.masculine.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _stol,
              displayValue: _stol.dictionary,
              correctValues: _stol.genitiv.singular,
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
            translation: N.t('ex_Ona_dolazi_iz_sretne_obitelji'),
// Ona dolazi iz sretne obitelji
            sentenceParts: [
              CaseSentencePart(displayValue: 'Ona dolazi iz'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: _sretan,
                displayValue: _sretan.dictionary,
                correctValues: _sretan.genitiv!.feminine!.singular,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.genitiv.singular,
                grammarType: GrammarTypes.noun,
              ),
            ],
          ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Moj_prijatelj_je_iz_drugog_grada'),
// Moj prijatelj je iz drugog grada
          sentenceParts: [
            CaseSentencePart(displayValue: 'Moj prijatelj je iz'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.drug,
              displayValue: AdjectiveBankGeneral.drug.dictionary,
              correctValues:
                  AdjectiveBankGeneral.drug.genitiv!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.grad,
              displayValue: NounBankGeneral.grad.dictionary,
              correctValues: NounBankGeneral.grad.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Poznajem_nekoliko_Srba_i_Hrvata'),
// Poznajem nekoliko Srba i Hrvata
          sentenceParts: [
            CaseSentencePart(displayValue: 'Poznajem nekoliko'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbin,
              displayValue: NounBankGeneral.srbin.dictionary,
              correctValues: NounBankGeneral.srbin.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvat,
              displayValue: NounBankGeneral.hrvat.dictionary,
              correctValues: NounBankGeneral.hrvat.genitiv.plural,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Neuter, isPlural: false,
          isAnimate: false, translation: N.t('ex_Nema_proljeca_bez_kise'),
// Nema proljeća/proleća bez kiše
          sentenceParts: [
            CaseSentencePart(displayValue: 'Nema'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _proljece,
              displayValue: _proljece.dictionary,
              correctValues: _proljece.genitiv.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'bez kiše'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Ne_volim_kraj_te_tuzne_knjige'),
// Ne volim kraj te tužne knjige
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne volim kraj'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.taj,
              displayValue: DemonstrativePronouns.taj.dictionary,
              correctValues:
                  DemonstrativePronouns.taj.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.tuzan,
              displayValue: AdjectiveBankGeneral.tuzan.dictionary,
              correctValues:
                  AdjectiveBankGeneral.tuzan.genitiv!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.knjiga,
              displayValue: NounBankGeneral.knjiga.dictionary,
              correctValues: NounBankGeneral.knjiga.genitiv.singular,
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
          translation: N.t('ex_Stani_iza_mene'),
          // Stani iza mene!
          sentenceParts: [
            CaseSentencePart(displayValue: 'Stani iza'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              displayValue: PersonalPronounWordBank.ja.dictionary,
              correctValues: PersonalPronounWordBank.ja.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: '!'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_S_tobom_ili_bez_tebe'),
          // S tobom ili bez tebe
          sentenceParts: [
            CaseSentencePart(displayValue: 'S tobom ili bez'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              displayValue: PersonalPronounWordBank.ti.dictionary,
              correctValues: PersonalPronounWordBank.ti.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Zbog_njega_sam_nosio_masku'),
          // Zbog njega sam nosio masku
          sentenceParts: [
            CaseSentencePart(displayValue: 'Zbog'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              displayValue: PersonalPronounWordBank.on.dictionary,
              correctValues: PersonalPronounWordBank.on.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'sam nosio masku'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Kako_cu_zivjeti_bez_nje'),
          // Kako ću živjeti bez nje?
          sentenceParts: [
            CaseSentencePart(
                displayValue:
                    'Kako ću ${isSerbian ? 'živeti' : 'živjeti'} bez'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: PersonalPronounWordBank.ona.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Svatko_od_nas_ima_nesto_dobro'),
          // Svatko od nas ima nešto dobro
          sentenceParts: [
            CaseSentencePart(displayValue: 'Svatko od'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              displayValue: PersonalPronounWordBank.mi.dictionary,
              correctValues: PersonalPronounWordBank.mi.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'ima nešto dobro'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_To_moze_biti_na_putu_do_vas'),
          // To može biti na putu do vas
          sentenceParts: [
            CaseSentencePart(displayValue: 'To može biti na putu do'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              displayValue: PersonalPronounWordBank.vi.dictionary,
              correctValues: PersonalPronounWordBank.vi.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Kod_njih_je_sve_obrnuto'),
          // Kod njih je sve obrnuto
          sentenceParts: [
            CaseSentencePart(displayValue: 'Kod'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: PersonalPronounWordBank.oni.dictionary,
              correctValues: PersonalPronounWordBank.oni.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'je sve obrnuto'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Dobio_sam_poklon_od_nje'),
// Dobio sam poklon od nje
          sentenceParts: [
            CaseSentencePart(displayValue: 'Dobio sam poklon od'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: PersonalPronounWordBank.ona.dictionary,
              correctValues: PersonalPronounWordBank.ona.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Ne_idemo_bez_vas'),
// Ne idemo bez vas
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ne idemo bez'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              displayValue: PersonalPronounWordBank.vi.dictionary,
              correctValues: PersonalPronounWordBank.vi.genitiv.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Sjedi_pored_mene'),
// Sjedi pored mene
          sentenceParts: [
            CaseSentencePart(
              displayValue: isSerbian ? 'Sedi pored' : 'Sjedi pored',
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              displayValue: PersonalPronounWordBank.ja.dictionary,
              correctValues: PersonalPronounWordBank.ja.genitiv.forms,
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
