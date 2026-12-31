import 'package:navika/lang_data/coach/coach_bank_item.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/lang_data/tested_ability.dart';

/// The Coach's questions. Only one choice fits each sentence, in every
/// dialect. An id is never used again for another question.
const coachQuestionBank = [
  CoachBankItem(
    id: 'q001',
    question: DialectText(serbian: 'Pijem ___ svako jutro.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'voda'),
      DialectText(serbian: 'vodu'),
      DialectText(serbian: 'vodom'),
      DialectText(serbian: 'vodi'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.caseAccusativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q002',
    question: DialectText(serbian: 'Vidim velikog ___ u dvorištu.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'pas'),
      DialectText(serbian: 'psa'),
      DialectText(serbian: 'psu'),
      DialectText(serbian: 'psom'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.caseAccusativeSingular,
      TestedAbility.accusativeAnimateMasculine,
    ],
  ),
  CoachBankItem(
    id: 'q003',
    question: DialectText(serbian: 'Kupujem novi ___.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'telefona'),
      DialectText(serbian: 'telefonu'),
      DialectText(serbian: 'telefonom'),
      DialectText(serbian: 'telefon'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.caseAccusativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q004',
    question: DialectText(serbian: 'Svakog jutra idem u ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'školu'),
      DialectText(serbian: 'škola'),
      DialectText(serbian: 'školom'),
      DialectText(serbian: 'školo'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.prepositionUAccusative,
    ],
  ),
  CoachBankItem(
    id: 'q005',
    question: DialectText(serbian: 'Živim u velikom ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'grad'),
      DialectText(serbian: 'grada'),
      DialectText(serbian: 'gradu'),
      DialectText(serbian: 'gradom'),
    ],
    abilities: [
      TestedAbility.caseLocativeNoun,
      TestedAbility.caseLocativeSingular,
      TestedAbility.prepositionULocative,
    ],
  ),
  CoachBankItem(
    id: 'q006',
    question: DialectText(serbian: 'Knjiga leži na ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'sto', croatian: 'stol', bosnian: 'sto'),
      DialectText(serbian: 'stolu'),
      DialectText(serbian: 'stola'),
      DialectText(serbian: 'stolom'),
    ],
    abilities: [
      TestedAbility.caseLocativeNoun,
      TestedAbility.caseLocativeSingular,
      TestedAbility.prepositionNaLocative,
    ],
  ),
  CoachBankItem(
    id: 'q007',
    question: DialectText(
        serbian: 'Svakog leta idemo na ___.',
        croatian: 'Svakog ljeta idemo na ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'moru'),
      DialectText(serbian: 'more'),
      DialectText(serbian: 'morem'),
      DialectText(serbian: 'morima'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.prepositionNaAccusative,
    ],
  ),
  CoachBankItem(
    id: 'q008',
    question: DialectText(serbian: 'U čaši nema ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'voda'),
      DialectText(serbian: 'vode'),
      DialectText(serbian: 'vodu'),
      DialectText(serbian: 'vodom'),
    ],
    abilities: [
      TestedAbility.caseGenitiveNoun,
      TestedAbility.caseGenitiveSingular,
    ],
  ),
  CoachBankItem(
    id: 'q009',
    question: DialectText(serbian: 'Ovo je auto mog ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'brat'),
      DialectText(serbian: 'bratu'),
      DialectText(serbian: 'brata'),
      DialectText(serbian: 'bratom'),
    ],
    abilities: [
      TestedAbility.caseGenitiveNoun,
      TestedAbility.caseGenitiveSingular,
    ],
  ),
  CoachBankItem(
    id: 'q010',
    question: DialectText(
        serbian: 'Moja porodica dolazi iz ___.',
        croatian: 'Moja obitelj dolazi iz ___.',
        bosnian: 'Moja porodica dolazi iz ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'Italija'),
      DialectText(serbian: 'Italije'),
      DialectText(serbian: 'Italiju'),
      DialectText(serbian: 'Italijom'),
    ],
    abilities: [
      TestedAbility.caseGenitiveNoun,
      TestedAbility.caseGenitiveSingular,
      TestedAbility.prepositionIz,
    ],
  ),
  CoachBankItem(
    id: 'q011',
    question: DialectText(serbian: 'Imam pet ___ u sobi.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'stolice'),
      DialectText(serbian: 'stolicu'),
      DialectText(serbian: 'stolica'),
      DialectText(serbian: 'stolicama'),
    ],
    abilities: [
      TestedAbility.countingFivePlus,
      TestedAbility.caseGenitivePlural,
    ],
  ),
  CoachBankItem(
    id: 'q012',
    question: DialectText(
        serbian: 'Kupila sam dve ___.', croatian: 'Kupila sam dvije ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'jabuke'),
      DialectText(serbian: 'jabuka'),
      DialectText(serbian: 'jabuci'),
      DialectText(serbian: 'jabukama'),
    ],
    abilities: [
      TestedAbility.countingTwoToFour,
    ],
  ),
  CoachBankItem(
    id: 'q013',
    question: DialectText(
        serbian: 'Imam jednog ___ i dve sestre.',
        croatian: 'Imam jednog ___ i dvije sestre.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'brat'),
      DialectText(serbian: 'brata'),
      DialectText(serbian: 'bratu'),
      DialectText(serbian: 'braće'),
    ],
    abilities: [
      TestedAbility.countingOne,
      TestedAbility.accusativeAnimateMasculine,
    ],
  ),
  CoachBankItem(
    id: 'q014',
    question: DialectText(serbian: 'On ima dvadeset jednu ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'godina'),
      DialectText(serbian: 'godinu'),
      DialectText(serbian: 'godine'),
      DialectText(serbian: 'godini'),
    ],
    abilities: [
      TestedAbility.countingOne,
    ],
  ),
  CoachBankItem(
    id: 'q015',
    question: DialectText(serbian: 'Moj sin ima osam ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'godina'),
      DialectText(serbian: 'godine'),
      DialectText(serbian: 'godinu'),
      DialectText(serbian: 'godini'),
    ],
    abilities: [
      TestedAbility.countingFivePlus,
    ],
  ),
  CoachBankItem(
    id: 'q016',
    question: DialectText(
        serbian: 'Dajem mleko ___.', croatian: 'Dajem mlijeko ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'mačka'),
      DialectText(serbian: 'mački'),
      DialectText(serbian: 'mačku'),
      DialectText(serbian: 'mačkom'),
    ],
    abilities: [
      TestedAbility.caseDativeNoun,
      TestedAbility.caseDativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q017',
    question: DialectText(serbian: 'Pišem pismo svojoj ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'sestra'),
      DialectText(serbian: 'sestru'),
      DialectText(serbian: 'sestri'),
      DialectText(serbian: 'sestrom'),
    ],
    abilities: [
      TestedAbility.caseDativeNoun,
      TestedAbility.caseDativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q018',
    question: DialectText(serbian: 'Kupio sam poklone svojim ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'prijateljima'),
      DialectText(serbian: 'prijatelje'),
      DialectText(serbian: 'prijatelji'),
      DialectText(serbian: 'prijatelja'),
    ],
    abilities: [
      TestedAbility.caseDativeNoun,
      TestedAbility.caseDativePlural,
    ],
  ),
  CoachBankItem(
    id: 'q019',
    question: DialectText(serbian: 'Idem na izlet sa svojim ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'bratom'),
      DialectText(serbian: 'brat'),
      DialectText(serbian: 'brata'),
      DialectText(serbian: 'bratu'),
    ],
    abilities: [
      TestedAbility.caseInstrumentalNoun,
      TestedAbility.caseInstrumentalSingular,
      TestedAbility.prepositionS,
    ],
  ),
  CoachBankItem(
    id: 'q020',
    question: DialectText(serbian: 'Na posao putujem ___.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'autobus'),
      DialectText(serbian: 'autobusa'),
      DialectText(serbian: 'autobusu'),
      DialectText(serbian: 'autobusom'),
    ],
    abilities: [
      TestedAbility.caseInstrumentalNoun,
      TestedAbility.caseInstrumentalSingular,
    ],
  ),
  CoachBankItem(
    id: 'q021',
    question: DialectText(
        serbian: 'Deca se igraju sa svojim ___.',
        croatian: 'Djeca se igraju sa svojim ___.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'igračke'),
      DialectText(serbian: 'igrački'),
      DialectText(serbian: 'igračaka'),
      DialectText(serbian: 'igračkama'),
    ],
    abilities: [
      TestedAbility.caseInstrumentalNoun,
      TestedAbility.caseInstrumentalPlural,
      TestedAbility.prepositionS,
    ],
  ),
  CoachBankItem(
    id: 'q022',
    question: DialectText(serbian: 'Dragi ___, kako si?'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'prijatelj'),
      DialectText(serbian: 'prijatelja'),
      DialectText(serbian: 'prijatelju'),
      DialectText(serbian: 'prijateljem'),
    ],
    abilities: [
      TestedAbility.caseVocativeNoun,
      TestedAbility.caseVocativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q023',
    question: DialectText(serbian: 'Dobro jutro, ___!'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'doktor'),
      DialectText(serbian: 'doktoru'),
      DialectText(serbian: 'doktora'),
      DialectText(serbian: 'doktore'),
    ],
    abilities: [
      TestedAbility.caseVocativeNoun,
      TestedAbility.caseVocativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q024',
    question: DialectText(
        serbian: '___ moja, gde si?', croatian: '___ moja, gdje si?'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'Majku'),
      DialectText(serbian: 'Majci'),
      DialectText(serbian: 'Majko'),
      DialectText(serbian: 'Majkom'),
    ],
    abilities: [
      TestedAbility.caseVocativeNoun,
      TestedAbility.caseVocativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q025',
    question: DialectText(serbian: 'Stalno priča o svojoj novoj ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'škola'),
      DialectText(serbian: 'školu'),
      DialectText(serbian: 'školi'),
      DialectText(serbian: 'školom'),
    ],
    abilities: [
      TestedAbility.caseLocativeNoun,
      TestedAbility.caseLocativeSingular,
      TestedAbility.prepositionO,
    ],
  ),
  CoachBankItem(
    id: 'q026',
    question: DialectText(serbian: 'Pričamo o našim ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'planovima'),
      DialectText(serbian: 'planovi'),
      DialectText(serbian: 'planove'),
      DialectText(serbian: 'planova'),
    ],
    abilities: [
      TestedAbility.caseLocativeNoun,
      TestedAbility.caseLocativePlural,
      TestedAbility.prepositionO,
    ],
  ),
  CoachBankItem(
    id: 'q027',
    question: DialectText(serbian: 'Ovo je ___ kuća.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'veliki'),
      DialectText(serbian: 'veliko'),
      DialectText(serbian: 'velika'),
      DialectText(serbian: 'velikom'),
    ],
    abilities: [
      TestedAbility.caseNominativeAdjective,
      TestedAbility.caseNominativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q028',
    question:
        DialectText(serbian: 'To je ___ dete.', croatian: 'To je ___ dijete.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'malo'),
      DialectText(serbian: 'mali'),
      DialectText(serbian: 'mala'),
      DialectText(serbian: 'malom'),
    ],
    abilities: [
      TestedAbility.caseNominativeAdjective,
      TestedAbility.caseNominativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q029',
    question: DialectText(serbian: 'Nosim ___ košulju.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'belu', croatian: 'bijelu'),
      DialectText(serbian: 'bela', croatian: 'bijela'),
      DialectText(serbian: 'beli', croatian: 'bijeli'),
      DialectText(serbian: 'belom', croatian: 'bijelom'),
    ],
    abilities: [
      TestedAbility.caseAccusativeAdjective,
      TestedAbility.caseAccusativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q030',
    question: DialectText(
        serbian: 'Poznajem jednog ___ čoveka.',
        croatian: 'Poznajem jednog ___ čovjeka.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'stari'),
      DialectText(serbian: 'staru'),
      DialectText(serbian: 'starog'),
      DialectText(serbian: 'starim'),
    ],
    abilities: [
      TestedAbility.caseAccusativeAdjective,
      TestedAbility.accusativeAnimateMasculine,
    ],
  ),
  CoachBankItem(
    id: 'q031',
    question: DialectText(serbian: 'Živimo u ___ kući.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'mala'),
      DialectText(serbian: 'maloj'),
      DialectText(serbian: 'malu'),
      DialectText(serbian: 'malom'),
    ],
    abilities: [
      TestedAbility.caseLocativeAdjective,
      TestedAbility.caseLocativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q032',
    question: DialectText(
        serbian: 'Razgovaram s ___ lekarom.',
        croatian: 'Razgovaram s ___ liječnikom.',
        bosnian: 'Razgovaram s ___ ljekarom.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'novi'),
      DialectText(serbian: 'novim'),
      DialectText(serbian: 'novog'),
      DialectText(serbian: 'novom'),
    ],
    abilities: [
      TestedAbility.caseInstrumentalAdjective,
      TestedAbility.caseInstrumentalSingular,
    ],
  ),
  CoachBankItem(
    id: 'q033',
    question: DialectText(serbian: 'Ovo je kuća moje ___ sestre.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'starija'),
      DialectText(serbian: 'stariju'),
      DialectText(serbian: 'starije'),
      DialectText(serbian: 'starijoj'),
    ],
    abilities: [
      TestedAbility.caseGenitiveAdjective,
      TestedAbility.caseGenitiveSingular,
    ],
  ),
  CoachBankItem(
    id: 'q034',
    question: DialectText(serbian: 'Dajem poklon ___ prijateljici.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'dobra'),
      DialectText(serbian: 'dobru'),
      DialectText(serbian: 'dobrom'),
      DialectText(serbian: 'dobroj'),
    ],
    abilities: [
      TestedAbility.caseDativeAdjective,
      TestedAbility.caseDativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q035',
    question: DialectText(serbian: 'S prozora vidimo ___ planine.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'visoke'),
      DialectText(serbian: 'visoki'),
      DialectText(serbian: 'visokim'),
      DialectText(serbian: 'visoka'),
    ],
    abilities: [
      TestedAbility.caseAccusativeAdjective,
      TestedAbility.caseAccusativePlural,
    ],
  ),
  CoachBankItem(
    id: 'q036',
    question: DialectText(serbian: '___ Ana, hvala ti na pismu.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'Dragi'),
      DialectText(serbian: 'Dragu'),
      DialectText(serbian: 'Draga'),
      DialectText(serbian: 'Dragoj'),
    ],
    abilities: [
      TestedAbility.caseVocativeAdjective,
      TestedAbility.caseVocativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q037',
    question: DialectText(serbian: '___ sestra živi u Beogradu.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'Moj'),
      DialectText(serbian: 'Moje'),
      DialectText(serbian: 'Moja'),
      DialectText(serbian: 'Moju'),
    ],
    abilities: [
      TestedAbility.possessiveAgreement,
    ],
  ),
  CoachBankItem(
    id: 'q038',
    question: DialectText(
        serbian: 'Gde je ___ pismo?', croatian: 'Gdje je ___ pismo?'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'tvoj'),
      DialectText(serbian: 'tvoja'),
      DialectText(serbian: 'tvoju'),
      DialectText(serbian: 'tvoje'),
    ],
    abilities: [
      TestedAbility.possessiveAgreement,
    ],
  ),
  CoachBankItem(
    id: 'q039',
    question: DialectText(
        serbian: '___ devojka je moja sestra.',
        croatian: '___ djevojka je moja sestra.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'Ovaj'),
      DialectText(serbian: 'Ova'),
      DialectText(serbian: 'Ovo'),
      DialectText(serbian: 'Ovu'),
    ],
    abilities: [
      TestedAbility.demonstrativeAgreement,
    ],
  ),
  CoachBankItem(
    id: 'q040',
    question: DialectText(serbian: 'Moj brat je ___ od mene.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'visok'),
      DialectText(serbian: 'viši'),
      DialectText(serbian: 'najviši'),
      DialectText(serbian: 'visoki'),
    ],
    abilities: [
      TestedAbility.adjectiveComparative,
    ],
  ),
  CoachBankItem(
    id: 'q041',
    question: DialectText(
        serbian: 'Danas je ___ nego juče.',
        croatian: 'Danas je ___ nego jučer.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'toplije'),
      DialectText(serbian: 'toplo'),
      DialectText(serbian: 'najtoplije'),
      DialectText(serbian: 'topla'),
    ],
    abilities: [
      TestedAbility.adjectiveComparative,
    ],
  ),
  CoachBankItem(
    id: 'q042',
    question: DialectText(serbian: 'Ona je ___ učenica u razredu.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'bolje'),
      DialectText(serbian: 'najbolje'),
      DialectText(serbian: 'dobro'),
      DialectText(serbian: 'najbolja'),
    ],
    abilities: [
      TestedAbility.adjectiveSuperlative,
    ],
  ),
  CoachBankItem(
    id: 'q043',
    question: DialectText(serbian: 'Danas je moj ___ dan na poslu.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'prvo'),
      DialectText(serbian: 'prva'),
      DialectText(serbian: 'prvi'),
      DialectText(serbian: 'prvu'),
    ],
    abilities: [
      TestedAbility.ordinalNumbers,
    ],
  ),
  CoachBankItem(
    id: 'q044',
    question: DialectText(
        serbian: 'Živim na ___ spratu.',
        croatian: 'Živim na ___ katu.',
        bosnian: 'Živim na ___ spratu.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'trećem'),
      DialectText(serbian: 'tri'),
      DialectText(serbian: 'treći'),
      DialectText(serbian: 'treća'),
    ],
    abilities: [
      TestedAbility.ordinalNumbers,
    ],
  ),
  CoachBankItem(
    id: 'q045',
    question: DialectText(
        serbian: 'Moj rođendan je ___ maja.',
        croatian: 'Moj rođendan je ___ svibnja.',
        bosnian: 'Moj rođendan je ___ maja.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'pet'),
      DialectText(serbian: 'petim'),
      DialectText(serbian: 'petu'),
      DialectText(serbian: 'petog'),
    ],
    abilities: [
      TestedAbility.ordinalNumbers,
    ],
  ),
  CoachBankItem(
    id: 'q046',
    question: DialectText(serbian: 'Marko je moj brat. Volim ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'mu'),
      DialectText(serbian: 'ga'),
      DialectText(serbian: 'on'),
      DialectText(serbian: 'njim'),
    ],
    abilities: [
      TestedAbility.caseAccusativePronoun,
      TestedAbility.caseAccusativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q047',
    question: DialectText(serbian: 'Ovo je Ana. Poznaješ li ___?'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'joj'),
      DialectText(serbian: 'ona'),
      DialectText(serbian: 'njoj'),
      DialectText(serbian: 'je'),
    ],
    abilities: [
      TestedAbility.caseAccusativePronoun,
      TestedAbility.caseAccusativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q048',
    question: DialectText(
        serbian: 'Ana je tužna. Kupio sam ___ cveće.',
        croatian: 'Ana je tužna. Kupio sam ___ cvijeće.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'je'),
      DialectText(serbian: 'nju'),
      DialectText(serbian: 'ona'),
      DialectText(serbian: 'joj'),
    ],
    abilities: [
      TestedAbility.caseDativePronoun,
      TestedAbility.caseDativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q049',
    question: DialectText(serbian: 'Molim te, reci ___ istinu.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'mi'),
      DialectText(serbian: 'me'),
      DialectText(serbian: 'ja'),
      DialectText(serbian: 'mnom'),
    ],
    abilities: [
      TestedAbility.caseDativePronoun,
      TestedAbility.caseDativeSingular,
    ],
  ),
  CoachBankItem(
    id: 'q050',
    question: DialectText(
        serbian: 'Čekaj me, idem sa ___.', croatian: 'Čekaj me, idem s ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'ti'),
      DialectText(serbian: 'tebe'),
      DialectText(serbian: 'tobom'),
      DialectText(serbian: 'tebi'),
    ],
    abilities: [
      TestedAbility.caseInstrumentalPronoun,
      TestedAbility.caseInstrumentalSingular,
      TestedAbility.prepositionS,
    ],
  ),
  CoachBankItem(
    id: 'q051',
    question: DialectText(serbian: 'Ovo pismo je za ___.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'ti'),
      DialectText(serbian: 'tebe'),
      DialectText(serbian: 'tebi'),
      DialectText(serbian: 'tobom'),
    ],
    abilities: [
      TestedAbility.caseAccusativePronoun,
      TestedAbility.caseAccusativeSingular,
      TestedAbility.prepositionZa,
    ],
  ),
  CoachBankItem(
    id: 'q052',
    question: DialectText(
        serbian: 'Oni nisu ovde. Pričali smo o ___.',
        croatian: 'Oni nisu ovdje. Pričali smo o ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'oni'),
      DialectText(serbian: 'njih'),
      DialectText(serbian: 'njima'),
      DialectText(serbian: 'ih'),
    ],
    abilities: [
      TestedAbility.caseLocativePronoun,
      TestedAbility.caseLocativePlural,
      TestedAbility.prepositionO,
    ],
  ),
  CoachBankItem(
    id: 'q053',
    question: DialectText(serbian: 'Marko je tu. Stojim pored ___.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'on'),
      DialectText(serbian: 'njemu'),
      DialectText(serbian: 'njega'),
      DialectText(serbian: 'njim'),
    ],
    abilities: [
      TestedAbility.caseGenitivePronoun,
      TestedAbility.caseGenitiveSingular,
    ],
  ),
  CoachBankItem(
    id: 'q054',
    question: DialectText(serbian: 'Večeras spavam ___ brata.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'prema'),
      DialectText(serbian: 'o'),
      DialectText(serbian: 'među'),
      DialectText(serbian: 'kod'),
    ],
    abilities: [
      TestedAbility.prepositionKod,
    ],
  ),
  CoachBankItem(
    id: 'q055',
    question: DialectText(serbian: 'Čaj pijem ___ šećera.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'bez'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'prema'),
      DialectText(serbian: 'u'),
    ],
    abilities: [
      TestedAbility.prepositionBez,
    ],
  ),
  CoachBankItem(
    id: 'q056',
    question: DialectText(
        serbian: 'Radim od ponedeljka ___ petka.',
        croatian: 'Radim od ponedjeljka ___ petka.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'do'),
      DialectText(serbian: 'iz'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'u'),
    ],
    abilities: [
      TestedAbility.prepositionDo,
    ],
  ),
  CoachBankItem(
    id: 'q057',
    question: DialectText(
        serbian: 'Voz vozi ___ Beograda do Zagreba.',
        croatian: 'Vlak vozi ___ Beograda do Zagreba.',
        bosnian: 'Voz vozi ___ Beograda do Zagreba.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'od'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'u'),
      DialectText(serbian: 'prema'),
    ],
    abilities: [
      TestedAbility.prepositionOd,
    ],
  ),
  CoachBankItem(
    id: 'q058',
    question: DialectText(serbian: 'Šetamo ___ park.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'iz'),
      DialectText(serbian: 'kod'),
      DialectText(serbian: 'od'),
      DialectText(serbian: 'kroz'),
    ],
    abilities: [
      TestedAbility.prepositionKroz,
    ],
  ),
  CoachBankItem(
    id: 'q059',
    question: DialectText(serbian: 'Film govori ___ ratu.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'za'),
      DialectText(serbian: 'kroz'),
      DialectText(serbian: 'od'),
      DialectText(serbian: 'o'),
    ],
    abilities: [
      TestedAbility.prepositionO,
    ],
  ),
  CoachBankItem(
    id: 'q060',
    question: DialectText(serbian: 'Lampa visi ___ stolom.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'nad'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'u'),
      DialectText(serbian: 'o'),
    ],
    abilities: [
      TestedAbility.prepositionNad,
    ],
  ),
  CoachBankItem(
    id: 'q061',
    question: DialectText(serbian: 'Mačka spava ___ krevetom.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'u'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'iz'),
      DialectText(serbian: 'pod'),
    ],
    abilities: [
      TestedAbility.prepositionPod,
    ],
  ),
  CoachBankItem(
    id: 'q062',
    question: DialectText(serbian: 'Odmaram se ___ ručka.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'posle', croatian: 'poslije'),
      DialectText(serbian: 'na'),
      DialectText(serbian: 'u'),
      DialectText(serbian: 'prema'),
    ],
    abilities: [
      TestedAbility.prepositionAfter,
    ],
  ),
  CoachBankItem(
    id: 'q063',
    question: DialectText(
        serbian: 'Sedi ___ prijateljima.', croatian: 'Sjedi ___ prijateljima.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'iz'),
      DialectText(serbian: 'kroz'),
      DialectText(serbian: 'bez'),
      DialectText(serbian: 'među'),
    ],
    abilities: [
      TestedAbility.prepositionMedu,
    ],
  ),
  CoachBankItem(
    id: 'q064',
    question: DialectText(serbian: 'Trenutno sam u ___.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'banka'),
      DialectText(serbian: 'banku'),
      DialectText(serbian: 'bankom'),
      DialectText(serbian: 'banci'),
    ],
    abilities: [
      TestedAbility.caseLocativeNoun,
      TestedAbility.prepositionULocative,
    ],
  ),
  CoachBankItem(
    id: 'q065',
    question: DialectText(
        serbian: 'Stavi tanjir na ___.',
        croatian: 'Stavi tanjur na ___.',
        bosnian: 'Stavi tanjir na ___.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'stolu'),
      DialectText(serbian: 'stola'),
      DialectText(serbian: 'stolom'),
      DialectText(serbian: 'sto', croatian: 'stol', bosnian: 'sto'),
    ],
    abilities: [
      TestedAbility.caseAccusativeNoun,
      TestedAbility.prepositionNaAccusative,
    ],
  ),
  CoachBankItem(
    id: 'q066',
    question: DialectText(serbian: 'Čekam te ispred ___.'),
    correctIndex: 2,
    choices: [
      DialectText(
          serbian: 'pozorište', croatian: 'kazalište', bosnian: 'pozorište'),
      DialectText(
          serbian: 'pozorištu', croatian: 'kazalištu', bosnian: 'pozorištu'),
      DialectText(
          serbian: 'pozorišta', croatian: 'kazališta', bosnian: 'pozorišta'),
      DialectText(
          serbian: 'pozorištem', croatian: 'kazalištem', bosnian: 'pozorištem'),
    ],
    abilities: [
      TestedAbility.caseGenitiveNoun,
      TestedAbility.prepositionIspred,
    ],
  ),
  CoachBankItem(
    id: 'q067',
    question: DialectText(serbian: 'Položio sam ispit zahvaljujući ___.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'tebi'),
      DialectText(serbian: 'ti'),
      DialectText(serbian: 'tebe'),
      DialectText(serbian: 'tobom'),
    ],
    abilities: [
      TestedAbility.caseDativePronoun,
      TestedAbility.prepositionZahvaljujuci,
    ],
  ),
  CoachBankItem(
    id: 'q068',
    question: DialectText(
        serbian: 'Ja ___ srpski.',
        croatian: 'Ja ___ hrvatski.',
        bosnian: 'Ja ___ bosanski.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'učiš'),
      DialectText(serbian: 'učim'),
      DialectText(serbian: 'uči'),
      DialectText(serbian: 'uče'),
    ],
    abilities: [
      TestedAbility.verbPresent1sg,
    ],
  ),
  CoachBankItem(
    id: 'q069',
    question: DialectText(serbian: 'Gde ti ___?', croatian: 'Gdje ti ___?'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'radim'),
      DialectText(serbian: 'radiš'),
      DialectText(serbian: 'radi'),
      DialectText(serbian: 'rade'),
    ],
    abilities: [
      TestedAbility.verbPresent2sg,
    ],
  ),
  CoachBankItem(
    id: 'q070',
    question: DialectText(serbian: 'Moj otac ___ novine svako jutro.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'čitam'),
      DialectText(serbian: 'čita'),
      DialectText(serbian: 'čitaju'),
      DialectText(serbian: 'čitaš'),
    ],
    abilities: [
      TestedAbility.verbPresent3sg,
    ],
  ),
  CoachBankItem(
    id: 'q071',
    question: DialectText(
        serbian: 'Mi ___ fudbal subotom.',
        croatian: 'Mi ___ nogomet subotom.',
        bosnian: 'Mi ___ fudbal subotom.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'igrate'),
      DialectText(serbian: 'igraju'),
      DialectText(serbian: 'igramo'),
      DialectText(serbian: 'igram'),
    ],
    abilities: [
      TestedAbility.verbPresent1pl,
    ],
  ),
  CoachBankItem(
    id: 'q072',
    question: DialectText(
        serbian: 'Vi često ___ kafu.',
        croatian: 'Vi često ___ kavu.',
        bosnian: 'Vi često ___ kahvu.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'pijemo'),
      DialectText(serbian: 'piju'),
      DialectText(serbian: 'piješ'),
      DialectText(serbian: 'pijete'),
    ],
    abilities: [
      TestedAbility.verbPresent2pl,
    ],
  ),
  CoachBankItem(
    id: 'q073',
    question: DialectText(serbian: 'Moji roditelji ___ na selu.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'živi'),
      DialectText(serbian: 'žive'),
      DialectText(serbian: 'živimo'),
      DialectText(serbian: 'živite'),
    ],
    abilities: [
      TestedAbility.verbPresent3pl,
    ],
  ),
  CoachBankItem(
    id: 'q074',
    question: DialectText(serbian: 'Ja ___ umoran.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'si'),
      DialectText(serbian: 'sam'),
      DialectText(serbian: 'je'),
      DialectText(serbian: 'su'),
    ],
    abilities: [
      TestedAbility.verbPresent1sg,
    ],
  ),
  CoachBankItem(
    id: 'q075',
    question: DialectText(serbian: 'Ja ___ gladan.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'nisam'),
      DialectText(serbian: 'ne sam'),
      DialectText(serbian: 'nije'),
      DialectText(serbian: 'nisi'),
    ],
    abilities: [
      TestedAbility.verbPresentNegative,
    ],
  ),
  CoachBankItem(
    id: 'q076',
    question: DialectText(serbian: 'On ___ meso.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'nije jede'),
      DialectText(serbian: 'jede ne'),
      DialectText(serbian: 'nema jede'),
      DialectText(serbian: 'ne jede'),
    ],
    abilities: [
      TestedAbility.verbPresentNegative,
    ],
  ),
  CoachBankItem(
    id: 'q077',
    question: DialectText(serbian: 'Ana je ___ knjigu.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'pročitala'),
      DialectText(serbian: 'pročitao'),
      DialectText(serbian: 'pročitalo'),
      DialectText(serbian: 'pročitali'),
    ],
    abilities: [
      TestedAbility.verbPastFeminineSingular,
    ],
  ),
  CoachBankItem(
    id: 'q078',
    question: DialectText(serbian: 'Marko je ___ ručak.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'skuvala', croatian: 'skuhala'),
      DialectText(serbian: 'skuvao', croatian: 'skuhao'),
      DialectText(serbian: 'skuvalo', croatian: 'skuhalo'),
      DialectText(serbian: 'skuvali', croatian: 'skuhali'),
    ],
    abilities: [
      TestedAbility.verbPastMasculineSingular,
    ],
  ),
  CoachBankItem(
    id: 'q079',
    question: DialectText(
        serbian: 'Dete je ___ celu noć.',
        croatian: 'Dijete je ___ cijelu noć.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'spavao'),
      DialectText(serbian: 'spavala'),
      DialectText(serbian: 'spavalo'),
      DialectText(serbian: 'spavali'),
    ],
    abilities: [
      TestedAbility.verbPastNeuterSingular,
    ],
  ),
  CoachBankItem(
    id: 'q080',
    question: DialectText(serbian: 'Moje sestre su ___ u Zagreb.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'otputovali'),
      DialectText(serbian: 'otputovala'),
      DialectText(serbian: 'otputovale'),
      DialectText(serbian: 'otputovao'),
    ],
    abilities: [
      TestedAbility.verbPastFemininePlural,
    ],
  ),
  CoachBankItem(
    id: 'q081',
    question: DialectText(
        serbian: 'Marko i Ivan su ___ juče.',
        croatian: 'Marko i Ivan su ___ jučer.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'stigle'),
      DialectText(serbian: 'stigli'),
      DialectText(serbian: 'stigao'),
      DialectText(serbian: 'stigla'),
    ],
    abilities: [
      TestedAbility.verbPastMasculinePlural,
    ],
  ),
  CoachBankItem(
    id: 'q082',
    question: DialectText(serbian: 'Mi ___ gledali film.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'ste'),
      DialectText(serbian: 'su'),
      DialectText(serbian: 'smo'),
      DialectText(serbian: 'sam'),
    ],
    abilities: [
      TestedAbility.verbPastAuxiliary,
    ],
  ),
  CoachBankItem(
    id: 'q083',
    question: DialectText(serbian: 'Ti ___ zaboravila ključeve.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'si'),
      DialectText(serbian: 'je'),
      DialectText(serbian: 'sam'),
      DialectText(serbian: 'ste'),
    ],
    abilities: [
      TestedAbility.verbPastAuxiliary,
    ],
  ),
  CoachBankItem(
    id: 'q084',
    question: DialectText(serbian: 'Ona ___ došla na posao.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'nisu'),
      DialectText(serbian: 'nije'),
      DialectText(serbian: 'ne je'),
      DialectText(serbian: 'nisam'),
    ],
    abilities: [
      TestedAbility.verbPastNegative,
    ],
  ),
  CoachBankItem(
    id: 'q085',
    question: DialectText(serbian: 'Ja ___ sutra raditi od kuće.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'ćeš'),
      DialectText(serbian: 'će'),
      DialectText(serbian: 'ćemo'),
      DialectText(serbian: 'ću'),
    ],
    abilities: [
      TestedAbility.verbFuture1sg,
    ],
  ),
  CoachBankItem(
    id: 'q086',
    question: DialectText(
        serbian: 'Oni ___ doći sledeće nedelje.',
        croatian: 'Oni ___ doći sljedeći tjedan.',
        bosnian: 'Oni ___ doći sljedeće sedmice.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'ću'),
      DialectText(serbian: 'ćeš'),
      DialectText(serbian: 'ćete'),
      DialectText(serbian: 'će'),
    ],
    abilities: [
      TestedAbility.verbFuture3pl,
    ],
  ),
  CoachBankItem(
    id: 'q087',
    question: DialectText(serbian: 'Mi ___ zakasniti.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'nećemo'),
      DialectText(serbian: 'neće'),
      DialectText(serbian: 'nećete'),
      DialectText(serbian: 'neću'),
    ],
    abilities: [
      TestedAbility.verbFutureNegative,
    ],
  ),
  CoachBankItem(
    id: 'q088',
    question: DialectText(
        serbian: 'Ja ___ želeo čaj, molim.',
        croatian: 'Ja ___ želio čaj, molim.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'bi'),
      DialectText(serbian: 'biste'),
      DialectText(serbian: 'bismo'),
      DialectText(serbian: 'bih'),
    ],
    abilities: [
      TestedAbility.verbConditional1sg,
    ],
  ),
  CoachBankItem(
    id: 'q089',
    question: DialectText(serbian: 'Marko, ___ prozor, molim te!'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'otvori'),
      DialectText(serbian: 'otvoriti'),
      DialectText(serbian: 'otvorite'),
      DialectText(serbian: 'otvara'),
    ],
    abilities: [
      TestedAbility.verbImperative2sg,
    ],
  ),
  CoachBankItem(
    id: 'q090',
    question: DialectText(
        serbian: '___ pušiti ovde, molim vas!',
        croatian: '___ pušiti ovdje, molim vas!'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'Nemoj'),
      DialectText(serbian: 'Nemam'),
      DialectText(serbian: 'Nije'),
      DialectText(serbian: 'Nemojte'),
    ],
    abilities: [
      TestedAbility.verbImperativeNegative,
    ],
  ),
  CoachBankItem(
    id: 'q091',
    question: DialectText(serbian: 'Kako ___?'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'zoveš se'),
      DialectText(serbian: 'si zoveš'),
      DialectText(serbian: 'se zoveš'),
      DialectText(serbian: 'te zoveš'),
    ],
    abilities: [
      TestedAbility.cliticOrder,
      TestedAbility.verbReflexiveSe,
    ],
  ),
  CoachBankItem(
    id: 'q092',
    question: DialectText(serbian: 'Moj sin ___ boji mraka.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'ga'),
      DialectText(serbian: 'je'),
      DialectText(serbian: 'se'),
      DialectText(serbian: 'si'),
    ],
    abilities: [
      TestedAbility.verbReflexiveSe,
    ],
  ),
  CoachBankItem(
    id: 'q093',
    question: DialectText(serbian: 'Imaš ___ brata?'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'li'),
      DialectText(serbian: 'da'),
      DialectText(serbian: 'je'),
      DialectText(serbian: 'ne'),
    ],
    abilities: [
      TestedAbility.questionLi,
    ],
  ),
  CoachBankItem(
    id: 'q094',
    question: DialectText(serbian: '___ živiš? U Splitu.'),
    correctIndex: 0,
    choices: [
      DialectText(serbian: 'Gde', croatian: 'Gdje'),
      DialectText(serbian: 'Kada'),
      DialectText(serbian: 'Ko', croatian: 'Tko', bosnian: 'Ko'),
      DialectText(serbian: 'Zašto'),
    ],
    abilities: [
      TestedAbility.questionWords,
    ],
  ),
  CoachBankItem(
    id: 'q095',
    question: DialectText(serbian: '___ je to? To je moj brat.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'Šta', croatian: 'Što', bosnian: 'Šta'),
      DialectText(serbian: 'Ko', croatian: 'Tko', bosnian: 'Ko'),
      DialectText(serbian: 'Gde', croatian: 'Gdje'),
      DialectText(serbian: 'Kada'),
    ],
    abilities: [
      TestedAbility.questionWords,
    ],
  ),
  CoachBankItem(
    id: 'q096',
    question: DialectText(
        serbian: '___ košta ova knjiga? Deset evra.',
        croatian: '___ košta ova knjiga? Deset eura.',
        bosnian: '___ košta ova knjiga? Deset maraka.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'Kako'),
      DialectText(serbian: 'Kada'),
      DialectText(serbian: 'Koliko'),
      DialectText(serbian: 'Ko', croatian: 'Tko', bosnian: 'Ko'),
    ],
    abilities: [
      TestedAbility.questionWords,
    ],
  ),
  CoachBankItem(
    id: 'q097',
    question: DialectText(serbian: 'Kasno je. Moram ___ kući.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'idem'),
      DialectText(serbian: 'išao'),
      DialectText(serbian: 'idi'),
      DialectText(serbian: 'ići'),
    ],
    abilities: [
      TestedAbility.verbModalWithSecondVerb,
    ],
  ),
  CoachBankItem(
    id: 'q098',
    question: DialectText(serbian: 'To je žena ___ radi u banci.'),
    correctIndex: 2,
    choices: [
      DialectText(serbian: 'koji'),
      DialectText(serbian: 'koje'),
      DialectText(serbian: 'koja'),
      DialectText(serbian: 'koju'),
    ],
    abilities: [
      TestedAbility.relativeKoji,
    ],
  ),
  CoachBankItem(
    id: 'q099',
    question: DialectText(serbian: 'Ovo je film ___ volim.'),
    correctIndex: 3,
    choices: [
      DialectText(serbian: 'koja'),
      DialectText(serbian: 'koje'),
      DialectText(serbian: 'kojim'),
      DialectText(serbian: 'koji'),
    ],
    abilities: [
      TestedAbility.relativeKoji,
    ],
  ),
  CoachBankItem(
    id: 'q100',
    question: DialectText(serbian: 'Počeo sam ___ novu knjigu.'),
    correctIndex: 1,
    choices: [
      DialectText(serbian: 'pročitati'),
      DialectText(serbian: 'čitati'),
      DialectText(serbian: 'pročitam'),
      DialectText(serbian: 'čitam'),
    ],
    abilities: [
      TestedAbility.verbAspectChoice,
    ],
  ),
];
