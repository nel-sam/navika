import 'package:navika/lang_data/words/adjectives.dart';
import 'package:navika/lang_data/words/demonstrative_pronouns.dart';
import 'package:navika/lang_data/words/ekavian/adjectives_ekavian.dart';
import 'package:navika/lang_data/words/ekavian/nouns_ekavian.dart';
import 'package:navika/lang_data/words/ijekavian/adjectives_ijekavian.dart';
import 'package:navika/lang_data/words/ijekavian/nouns_ijekavian.dart';
import 'package:navika/lang_data/words/nouns.dart';
import 'package:navika/lang_data/words/personal_pronouns.dart';
import 'package:navika/lang_data/words/possessive-pronouns.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/enums.dart';

class NominativExercises {
  late bool isCroatian;
  late bool isSerbian;
  final Cases caseType = Cases.Nom;

  NominativExercises(DialectType dialect) {
    this.isCroatian = dialect == DialectType.Croatia;
    this.isSerbian = dialect == DialectType.Serbia;
  }

  Noun get _covjek => isSerbian ? NounsEkavian.covek : NounsIjekavian.covjek;
  Noun get _djeca => isSerbian ? NounsEkavian.deca : NounsIjekavian.djeca;
  Noun get _djevojka =>
      isSerbian ? NounsEkavian.devojka : NounsIjekavian.djevojka;
  Noun get _proljece =>
      isSerbian ? NounsEkavian.prolece : NounBankGeneral.proljece;
  Noun get _stol => isSerbian ? NounsEkavian.stol : NounsIjekavian.stol;

  List<PANCombo> get general => [
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.grad.gender,
            isPlural: true,
            isAnimate: false,
            extraInfo:
                N.t('extrainfo_most_short_nouns_get_ovi_suffix_in_plural'),
            translation: N.t('ex_Koji_su_najljepsi_gradovi_na_svijetu'),
            // TODO: Koji su najljepši gradovi na svijetu?
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: DemonstrativePronouns.koji,
                displayValue: '',
                correctValues:
                    DemonstrativePronouns.koji.nominativ!.neuter!.plural,
                grammarType: GrammarTypes.demonstrativePronoun,
              ),
              CaseSentencePart(displayValue: 'su'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: isCroatian
                    ? AdjectivesIjekavian.najljepsi
                    : AdjectivesEkavian.najlepsi,
                displayValue: '',
                correctValues: isCroatian
                    ? AdjectivesIjekavian.najljepsi.nominativ!.neuter!.plural
                    : AdjectivesEkavian.najlepsi.nominativ!.neuter!.plural,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.grad,
                displayValue: '',
                correctValues: NounBankGeneral.grad.nominativ.plural,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'na svijetu?'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.jezero.gender,
            isPlural: true,
            isAnimate: false,
            translation: N.t('ex_Mala_jezera_počela_su_se_povecavati'),
            // Mala jezera počela su se povećavati
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: AdjectiveBankGeneral.mali,
                displayValue: '',
                correctValues:
                    AdjectiveBankGeneral.mali.nominativ!.neuter!.plural,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.jezero,
                displayValue: '',
                correctValues: NounBankGeneral.jezero.nominativ.plural,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'počela su se povećavati'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounsIjekavian.kava.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Cija_je_kava'),
            // Čija je kava/kafa?
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: AdjectiveBankGeneral.ciji,
                displayValue: '',
                correctValues:
                    AdjectiveBankGeneral.ciji.nominativ!.feminine!.singular,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(displayValue: 'je'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject:
                    isCroatian ? NounsIjekavian.kava : NounsEkavian.kafa,
                displayValue: '',
                correctValues: isCroatian
                    ? NounsIjekavian.kava.nominativ.singular
                    : NounsEkavian.kafa.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: '?'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: Genders.Feminine,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Koja_je_najbolja_sezona'),
            // Koja je najbolja sezona?
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: DemonstrativePronouns.koji,
                displayValue: '',
                correctValues:
                    DemonstrativePronouns.koji.nominativ!.feminine!.singular,
                grammarType: GrammarTypes.demonstrativePronoun,
              ),
              CaseSentencePart(displayValue: 'je najbolja sezona?'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounsIjekavian.sto.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Sto_je_to'),
            // Što/Šta je to?
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject:
                    isCroatian ? NounsIjekavian.sto : NounsEkavian.sta,
                displayValue: '',
                correctValues: isCroatian
                    ? NounsIjekavian.sto.nominativ.singular
                    : NounsEkavian.sta.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'je to?'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: isCroatian
                ? NounsIjekavian.zrakoplov.gender
                : NounsEkavian.avion.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_taj_stari_avion_ima_dva_krila'),
            // Taj stari avion ima dva krila
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: DemonstrativePronouns.taj,
                displayValue: '',
                correctValues:
                    DemonstrativePronouns.taj.nominativ!.masculine.singular,
                grammarType: GrammarTypes.demonstrativePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: AdjectiveBankGeneral.star,
                displayValue: '',
                correctValues:
                    AdjectiveBankGeneral.star.nominativ!.masculine.singular,
                grammarType: GrammarTypes.adjective,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject:
                    isCroatian ? NounsIjekavian.zrakoplov : NounsEkavian.avion,
                displayValue: '',
                correctValues: isCroatian
                    ? NounsIjekavian.zrakoplov.nominativ.singular
                    : NounsEkavian.avion.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'ima dva krila'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.francuska.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_francuska_ima_oko_61_milijun_stanovnika'),
            // Francuska ima oko 61 milijun stanovnika
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.francuska,
                displayValue: '',
                correctValues: NounBankGeneral.francuska.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'ima oko 61 milijun stanovnika'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.bosna.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Bosna_i_Srbija_imaju_planine'),
            // Bosna i Srbija imaju planine
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.bosna,
                displayValue: '',
                correctValues: NounBankGeneral.bosna.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'i'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.srbija,
                displayValue: '',
                correctValues: NounBankGeneral.srbija.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'imaju planine'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.lice.gender,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Lice_je_prednji_dio_glave'),
            // Lice je prednji dio glave
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.lice,
                displayValue: '',
                correctValues: NounBankGeneral.lice.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'je prednji dio glave'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.majka.gender,
            isPlural: false,
            isAnimate: true,
            translation: N.t('ex_Njezina_majka_je_žena_koja_voli_putovati'),
            // Njezina majka je žena koja voli putovati
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: PossessivePronounBank.njezin,
                displayValue: '',
                correctValues:
                    PossessivePronounBank.njezin.nominativ!.feminine!.singular,
                grammarType: GrammarTypes.possessivePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.majka,
                displayValue: '',
                correctValues: NounBankGeneral.majka.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'je'),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.zena,
                displayValue: '',
                correctValues: NounBankGeneral.zena.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'koja voli putovati'),
            ]),
        PANCombo(
            caseType: caseType,
            gender: NounBankGeneral.sestra.gender,
            isPlural: true,
            isAnimate: true,
            translation: N.t('ex_Moja_sestra_boje_se_biti_same'),
            // Moja sestra boje se biti same
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: PossessivePronounBank.moj,
                displayValue: '',
                correctValues:
                    PossessivePronounBank.moj.nominativ!.feminine!.plural,
                grammarType: GrammarTypes.possessivePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounBankGeneral.sestra,
                displayValue: '',
                correctValues: NounBankGeneral.sestra.nominativ.plural,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'se boje biti same'),
            ]),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Nasa_kuca_je_blizu_centra'),
// Naša kuća je blizu centra
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.nas,
              displayValue: PossessivePronounBank.nas.dictionary,
              correctValues:
                  PossessivePronounBank.nas.nominativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.kuca,
              displayValue: NounBankGeneral.kuca.dictionary,
              correctValues: NounBankGeneral.kuca.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je blizu centra'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Stari_bicikl_stoji_ispred_kuce'),
// Stari bicikl stoji ispred kuće
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.star,
              displayValue: AdjectiveBankGeneral.star.dictionary,
              correctValues:
                  AdjectiveBankGeneral.star.nominativ!.masculine.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bicikl,
              displayValue: NounBankGeneral.bicikl.dictionary,
              correctValues: NounBankGeneral.bicikl.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'stoji ispred kuće'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Male_pekare_rade_i_nedjeljom'),
// Male pekare rade i nedjeljom
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.mali,
              displayValue: AdjectiveBankGeneral.mali.dictionary,
              correctValues:
                  AdjectiveBankGeneral.mali.nominativ!.feminine!.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pekara,
              displayValue: NounBankGeneral.pekara.dictionary,
              correctValues: NounBankGeneral.pekara.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              displayValue: isSerbian ? 'rade i nedeljom' : 'rade i nedjeljom',
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Moji_prijatelji_zive_u_Bosni'),
// Moji prijatelji žive u Bosni
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.nominativ!.masculine.plural,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.prijatelj,
              displayValue: NounBankGeneral.prijatelj.dictionary,
              correctValues: NounBankGeneral.prijatelj.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'žive u Bosni'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Skupi_telefoni_nisu_uvijek_bolji'),
// Skupi telefoni nisu uvijek bolji
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.skup,
              displayValue: AdjectiveBankGeneral.skup.dictionary,
              correctValues:
                  AdjectiveBankGeneral.skup.nominativ!.masculine.plural,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.telefon,
              displayValue: NounBankGeneral.telefon.dictionary,
              correctValues: NounBankGeneral.telefon.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
              displayValue: isSerbian ? 'nisu uvek bolji' : 'nisu uvijek bolji',
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Crna_macka_spava_na_krevetu'),
// Crna mačka spava na krevetu
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.crni,
              displayValue: AdjectiveBankGeneral.crni.dictionary,
              correctValues:
                  AdjectiveBankGeneral.crni.nominativ!.feminine!.singular,
              grammarType: GrammarTypes.adjective,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.macka,
              displayValue: NounBankGeneral.macka.dictionary,
              correctValues: NounBankGeneral.macka.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'spava na krevetu'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Ljeto_je_najtoplije_godisnje_doba'),
// Ljeto je najtoplije godišnje doba
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject:
                  isSerbian ? NounsEkavian.leto : NounsIjekavian.ljeto,
              displayValue: isSerbian
                  ? NounsEkavian.leto.dictionary
                  : NounsIjekavian.ljeto.dictionary,
              correctValues: isSerbian
                  ? NounsEkavian.leto.nominativ.singular
                  : NounsIjekavian.ljeto.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je najtoplije godišnje doba'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Taj_covjek_radi_u_banci'),
          // Taj čovjek/čovek radi u banci
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.taj,
              displayValue: DemonstrativePronouns.taj.dictionary,
              correctValues:
                  DemonstrativePronouns.taj.nominativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'radi u banci'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_covjek_plural_is_ljudi'),
          translation: N.t('ex_Ljudi_su_ovdje_jako_ljubazni'),
          // Ljudi su ovdje/ovde jako ljubazni
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _covjek,
              displayValue: _covjek.dictionary,
              correctValues: _covjek.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
                displayValue: isSerbian
                    ? 'su ovde jako ljubazni'
                    : 'su ovdje jako ljubazni'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Djeca_se_igraju_u_parku'),
          // Djeca/Deca se igraju u parku
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'se igraju u parku'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: true,
          isAnimate: true,
          extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
          translation: N.t('ex_Nasa_djeca_idu_u_skolu'),
          // Naša djeca/deca idu u školu
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.nas,
              displayValue: PossessivePronounBank.nas.dictionary,
              correctValues:
                  PossessivePronounBank.nas.nominativ!.feminine!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'idu u školu'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Dijete_spava_u_svojoj_sobi'),
          // Dijete/Dete spava u svojoj sobi
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djeca,
              displayValue: _djeca.dictionary,
              correctValues: _djeca.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'spava u svojoj sobi'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Feminine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Ova_djevojka_radi_u_pekari'),
// Ova djevojka/devojka radi u pekari
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.ovaj,
              displayValue: PossessivePronounBank.ovaj.dictionary,
              correctValues:
                  PossessivePronounBank.ovaj.nominativ!.feminine!.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _djevojka,
              displayValue: _djevojka.dictionary,
              correctValues: _djevojka.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'radi u pekari'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: true,
          isAnimate: true, translation: N.t('ex_Hrvati_i_Srbi_zive_na_Balkanu'),
// Hrvati i Srbi žive na Balkanu
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvat,
              displayValue: NounBankGeneral.hrvat.dictionary,
              correctValues: NounBankGeneral.hrvat.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.srbin,
              displayValue: NounBankGeneral.srbin.dictionary,
              correctValues: NounBankGeneral.srbin.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'žive na Balkanu'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Svaki_Balkanac_voli_kavu'),
// Svaki Balkanac voli kavu/kafu
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.svaki,
              displayValue: DemonstrativePronouns.svaki.dictionary,
              correctValues:
                  DemonstrativePronouns.svaki.nominativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.balkanac,
              displayValue: NounBankGeneral.balkanac.dictionary,
              correctValues: NounBankGeneral.balkanac.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(
                displayValue: isCroatian ? 'voli kavu' : 'voli kafu'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Neuter,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Proljece_je_moje_omiljeno_godisnje_doba'),
// Proljeće/Proleće je moje omiljeno godišnje doba
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _proljece,
              displayValue: _proljece.dictionary,
              correctValues: _proljece.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.moj,
              displayValue: PossessivePronounBank.moj.dictionary,
              correctValues:
                  PossessivePronounBank.moj.nominativ!.neuter!.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(displayValue: 'omiljeno godišnje doba'),
          ],
        ),
        if (!isSerbian)
          PANCombo(
            caseType: caseType,
            gender: Genders.Feminine,
            isPlural: false,
            isAnimate: false,
            translation: N.t('ex_Njihova_obitelj_zivi_u_Zagrebu'),
// Njihova obitelj živi u Zagrebu
            sentenceParts: [
              CaseSentencePart(
                isCorrectable: true,
                actualObject: PossessivePronounBank.njihov,
                displayValue: PossessivePronounBank.njihov.dictionary,
                correctValues:
                    PossessivePronounBank.njihov.nominativ!.feminine!.singular,
                grammarType: GrammarTypes.possessivePronoun,
              ),
              CaseSentencePart(
                isCorrectable: true,
                actualObject: NounsIjekavian.obitelj,
                displayValue: NounsIjekavian.obitelj.dictionary,
                correctValues: NounsIjekavian.obitelj.nominativ.singular,
                grammarType: GrammarTypes.noun,
              ),
              CaseSentencePart(displayValue: 'živi u Zagrebu'),
            ],
          ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: true, translation: N.t('ex_Onaj_muskarac_je_moj_otac'),
// Onaj muškarac je moj otac
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: DemonstrativePronouns.onaj,
              displayValue: DemonstrativePronouns.onaj.dictionary,
              correctValues:
                  DemonstrativePronouns.onaj.nominativ!.masculine.singular,
              grammarType: GrammarTypes.demonstrativePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.muskarac,
              displayValue: NounBankGeneral.muskarac.dictionary,
              correctValues: NounBankGeneral.muskarac.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je moj otac'),
          ],
        ),
        PANCombo(
          caseType: caseType, gender: Genders.Masculine, isPlural: false,
          isAnimate: false, translation: N.t('ex_Ovo_je_vas_stol'),
// Ovo je vaš stol/sto
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ovo je'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PossessivePronounBank.vas,
              displayValue: PossessivePronounBank.vas.dictionary,
              correctValues:
                  PossessivePronounBank.vas.nominativ!.masculine.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: _stol,
              displayValue: _stol.dictionary,
              correctValues: _stol.nominativ.singular,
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
          translation: N.t('ex_Ja_volim_knjige'),
          // Ja volim knjige
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ja,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ja.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'volim knjige'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ti_si_ljubazni'),
          // Ti si ljubazni
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ti,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ti.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'si ljubazni'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Masculine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ali_on_je_pravi gospodin'),
          // Ali on je pravi gospodin
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ali'),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.on,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.on.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'je pravi gospodin'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ona_je_jela'),
          // Ona je jela
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.ona.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'je jela'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Mi_smo_braca'),
          // Mi smo braća
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.mi.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'smo braća'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Vi_ste_prijatelji_moji'),
          // Vi ste prijatelji moji
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.vi,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.vi.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'ste prijatelji moji'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Oni_idu_u_skolu'),
          // Oni idu u školu
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              grammarType: GrammarTypes.personalPronoun,
              correctValues: PersonalPronounWordBank.oni.nominativ.forms,
            ),
            CaseSentencePart(displayValue: 'idu u školu'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Mi_ucimo_nove_rijeci'),
// Mi učimo nove riječi
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.mi,
              displayValue: '',
              correctValues: PersonalPronounWordBank.mi.nominativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(
              displayValue: isSerbian ? 'učimo nove reči' : 'učimo nove riječi',
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Feminine,
          isPlural: false,
          isAnimate: true,
          translation: N.t('ex_Ona_svira_gitaru_u_parku'),
// Ona svira gitaru u parku
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.ona,
              displayValue: '',
              correctValues: PersonalPronounWordBank.ona.nominativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'svira gitaru u parku'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: Genders.Unspecific,
          isPlural: true,
          isAnimate: true,
          translation: N.t('ex_Oni_zive_u_velikoj_kuci'),
// Oni žive u velikoj kući
          sentenceParts: [
            CaseSentencePart(
              isCorrectable: true,
              actualObject: PersonalPronounWordBank.oni,
              displayValue: '',
              correctValues: PersonalPronounWordBank.oni.nominativ.forms,
              grammarType: GrammarTypes.personalPronoun,
            ),
            CaseSentencePart(displayValue: 'žive u velikoj kući'),
          ],
        ),
      ];

  List<PANCombo> get premium => [
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.bicikl.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_To_je_sestrin_novi_bicikl'),
          // To je sestrin novi bicikl
          sentenceParts: [
            CaseSentencePart(displayValue: 'To je'),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.sestrin,
              grammarType: GrammarTypes.personalPronoun,
              correctValues:
                  AdjectiveBankGeneral.sestrin.nominativ!.masculine.singular,
            ),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.nov,
              grammarType: GrammarTypes.personalPronoun,
              correctValues:
                  AdjectiveBankGeneral.nov.nominativ!.masculine.singular,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.bicikl,
              displayValue: '',
              correctValues: NounBankGeneral.bicikl.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.pas.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Marijini_psi_nisu_dresirani'),
          // Marijini psi nisu dresirani
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.marijin,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.marijin.nominativ!.masculine.plural,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.pas,
              displayValue: '',
              correctValues: NounBankGeneral.pas.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'nisu dresirani'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.torta.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Bakine_torte_su_najbolje'),
          // Bakine torte su najbolje
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.bakin,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.bakin.nominativ!.feminine!.plural,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.torta,
              displayValue: '',
              correctValues: NounBankGeneral.torta.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'su'),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.najbolji,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.najbolji.nominativ!.feminine!.plural,
            ),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.sestra.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Denisova_sestra_nedavno_se_udala'),
          // Denisova sestra nedavno se udala
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.denisov,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.denisov.nominativ!.feminine!.singular,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.sestra,
              displayValue: '',
              correctValues: NounBankGeneral.sestra.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'nedavno se udala'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.jezero.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Koje_je_najbolje_balkansko_jezero'),
          // Koje je najbolje balkansko jezero?
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: DemonstrativePronouns.koji,
              grammarType: GrammarTypes.demonstrativePronoun,
              correctValues:
                  DemonstrativePronouns.koji.nominativ!.neuter!.singular,
            ),
            CaseSentencePart(displayValue: 'je najbolje'),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.balkanski,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.balkanski.nominativ!.neuter!.singular,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.jezero,
              displayValue: '',
              correctValues: NounBankGeneral.jezero.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: '?'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.selo.gender,
          isPlural: true,
          isAnimate: false,
          translation: N.t('ex_Japanska_sela_su_lijepa'),
          // Japanska sela su lijepa/lepa
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.japanski,
              grammarType: GrammarTypes.adjective,
              correctValues:
                  AdjectiveBankGeneral.japanski.nominativ!.neuter!.plural,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.selo,
              displayValue: '',
              correctValues: NounBankGeneral.selo.nominativ.plural,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: isSerbian ? 'su lepa' : 'su lijepa'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.selo.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Ana_je_marijino_i_denisovo_dijete'),
          // Ana je Marijino i Denisovo dijete/dete
          sentenceParts: [
            CaseSentencePart(displayValue: 'Ana je'),
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.marijin,
              grammarType: GrammarTypes.possessivePronoun,
              correctValues:
                  AdjectiveBankGeneral.marijin.nominativ!.masculine.singular,
            ),
            CaseSentencePart(displayValue: 'i'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.denisov,
              displayValue: '',
              correctValues:
                  AdjectiveBankGeneral.denisov.nominativ!.masculine.singular,
              grammarType: GrammarTypes.possessivePronoun,
            ),
            CaseSentencePart(displayValue: this.isSerbian ? 'dete' : 'dijete'),
          ],
        ),
        PANCombo(
          caseType: caseType,
          gender: NounBankGeneral.majka.gender,
          isPlural: false,
          isAnimate: false,
          translation: N.t('ex_Anina_majka_je_hrvatica'),
          // Anina majka je hrvatica
          sentenceParts: [
            CaseSentencePart(
              displayValue: '',
              isCorrectable: true,
              actualObject: AdjectiveBankGeneral.anin,
              grammarType: GrammarTypes.possessivePronoun,
              correctValues:
                  AdjectiveBankGeneral.anin.nominativ!.feminine!.singular,
            ),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.majka,
              displayValue: '',
              correctValues: NounBankGeneral.majka.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
            CaseSentencePart(displayValue: 'je'),
            CaseSentencePart(
              isCorrectable: true,
              actualObject: NounBankGeneral.hrvatica,
              displayValue: '',
              correctValues: NounBankGeneral.hrvatica.nominativ.singular,
              grammarType: GrammarTypes.noun,
            ),
          ],
        ),
      ];
}
