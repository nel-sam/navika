import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/utilities/navika_helpers.dart';

class NounsIjekavian {
  static final Noun mjesto = Noun(
    dictionary: 'mjesto',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['mjesto'], plural: ['mjesta']),
    genitiv: new DeclensionByCount(singular: ['mjesta'], plural: ['mjesta']),
    dativ: new DeclensionByCount(singular: ['mjestu'], plural: ['mjestima']),
    akuzativ: new DeclensionByCount(singular: ['mjesto'], plural: ['mjesta']),
    lokativ: new DeclensionByCount(singular: ['mjestu'], plural: ['mjestima']),
    vokativ: new DeclensionByCount(singular: ['mjesto'], plural: ['mjesta']),
    instrumental:
        new DeclensionByCount(singular: ['mjestom'], plural: ['mjestima']),
  );

  static final Noun kava = Noun(
    dictionary: 'kava',
    tags: [Tags.Food, Tags.Drink],
    gender: Genders.Feminine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['kava'], plural: ['kave']),
    akuzativ: new DeclensionByCount(singular: ['kavu'], plural: ['kave']),
    instrumental:
        new DeclensionByCount(singular: ['kavom'], plural: ['kavama']),
    lokativ: new DeclensionByCount(singular: ['kavi'], plural: ['kavama']),
    dativ: new DeclensionByCount(singular: ['kavi'], plural: ['kavama']),
    genitiv: new DeclensionByCount(singular: ['kave'], plural: ['kava']),
    vokativ: new DeclensionByCount(singular: ['kavo'], plural: ['kave']),
  );

  // Što is not a noun but the Noun class best represents it
  static final Noun sto = Noun(
    dictionary: 'što',
    tags: [Tags.FlatSurface, Tags.Furniture, Tags.Portable],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['što'], plural: ['što']),
    akuzativ: new DeclensionByCount(singular: ['što'], plural: ['što']),
    instrumental: new DeclensionByCount(singular: ['čime'], plural: ['čime']),
    lokativ: new DeclensionByCount(singular: ['čemu'], plural: ['čemu']),
    dativ: new DeclensionByCount(singular: ['čemu'], plural: ['čemu']),
    genitiv: new DeclensionByCount(singular: ['čega'], plural: ['čega']),
    vokativ: new DeclensionByCount(singular: [''], plural: ['']),
  );

  static final Noun covjek = Noun(
    translationKey: 'noun_covjek',
    dictionary: 'čovjek/ljudi',
    extraInfo: N.t('extrainfo_covjek_plural_is_ljudi'),
    tags: [Tags.Human],
    gender: Genders.Masculine,
    isAnimate: true,
    nominativ: new DeclensionByCount(singular: ['čovjek'], plural: ['ljudi']),
    genitiv: new DeclensionByCount(singular: ['čovjeka'], plural: ['ljudi']),
    dativ: new DeclensionByCount(singular: ['čovjeku'], plural: ['ljudima']),
    akuzativ: new DeclensionByCount(singular: ['čovjeka'], plural: ['ljude']),
    lokativ: new DeclensionByCount(singular: ['čovjeku'], plural: ['ljudima']),
    vokativ: new DeclensionByCount(singular: ['čovječe'], plural: ['ljudi']),
    instrumental:
        new DeclensionByCount(singular: ['čovjekom'], plural: ['ljudima']),
  );

  static final Noun stol = Noun(
    dictionary: 'stol',
    tags: [Tags.FlatSurface, Tags.Furniture, Tags.Portable],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['stol'], plural: ['stolovi']),
    akuzativ: new DeclensionByCount(singular: ['stol'], plural: ['stolove']),
    instrumental:
        new DeclensionByCount(singular: ['stolom'], plural: ['stolovima']),
    lokativ: new DeclensionByCount(singular: ['stolu'], plural: ['stolovima']),
    dativ: new DeclensionByCount(singular: ['stolu'], plural: ['stolovima']),
    genitiv: new DeclensionByCount(singular: ['stola'], plural: ['stolova']),
    vokativ: new DeclensionByCount(singular: ['stole'], plural: ['stolovi']),
  );
  static final Noun zrakoplov = Noun(
    dictionary: 'zrakoplov',
    tags: [Tags.Vehicle],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ:
        new DeclensionByCount(singular: ['zrakoplov'], plural: ['zrakoplovi']),
    genitiv:
        new DeclensionByCount(singular: ['zrakoplova'], plural: ['zrakoplova']),
    dativ: new DeclensionByCount(
        singular: ['zrakoplovu'], plural: ['zrakoplovima']),
    akuzativ:
        new DeclensionByCount(singular: ['zrakoplov'], plural: ['zrakoplove']),
    lokativ: new DeclensionByCount(
        singular: ['zrakoplovu'], plural: ['zrakoplovima']),
    vokativ:
        new DeclensionByCount(singular: ['zrakoplove'], plural: ['zrakoplovi']),
    instrumental: new DeclensionByCount(
        singular: ['zrakoplovom'], plural: ['zrakoplovima']),
  );
  static final Noun djevojka = Noun(
    dictionary: 'djevojka',
    tags: [Tags.Human],
    gender: Genders.Feminine,
    isAnimate: true,
    nominativ:
        new DeclensionByCount(singular: ['djevojka'], plural: ['djevojke']),
    genitiv:
        new DeclensionByCount(singular: ['djevojke'], plural: ['djevojaka']),
    dativ:
        new DeclensionByCount(singular: ['djevojci'], plural: ['djevojkama']),
    akuzativ:
        new DeclensionByCount(singular: ['djevojku'], plural: ['djevojke']),
    lokativ:
        new DeclensionByCount(singular: ['djevojci'], plural: ['djevojkama']),
    vokativ:
        new DeclensionByCount(singular: ['djevojko'], plural: ['djevojke']),
    instrumental:
        new DeclensionByCount(singular: ['djevojkom'], plural: ['djevojkama']),
  );

  static final Noun proljece = Noun(
    dictionary: 'proljeće',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ:
        new DeclensionByCount(singular: ['proljeće'], plural: ['proljeća']),
    genitiv:
        new DeclensionByCount(singular: ['proljeća'], plural: ['proljeća']),
    dativ:
        new DeclensionByCount(singular: ['proljeću'], plural: ['proljećima']),
    akuzativ:
        new DeclensionByCount(singular: ['proljeće'], plural: ['proljeća']),
    lokativ:
        new DeclensionByCount(singular: ['proljeću'], plural: ['proljećima']),
    vokativ:
        new DeclensionByCount(singular: ['proljeće'], plural: ['proljeća']),
    instrumental:
        new DeclensionByCount(singular: ['proljećem'], plural: ['proljećima']),
  );
  
  static final Noun ljeto = Noun(
    dictionary: 'ljeto',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['ljeto'], plural: ['ljeta']),
    genitiv: new DeclensionByCount(singular: ['ljeta'], plural: ['ljeta']),
    dativ: new DeclensionByCount(singular: ['ljetu'], plural: ['ljetima']),
    akuzativ: new DeclensionByCount(singular: ['ljeto'], plural: ['ljeta']),
    lokativ: new DeclensionByCount(singular: ['ljetu'], plural: ['ljetima']),
    vokativ: new DeclensionByCount(singular: ['ljeto'], plural: ['ljeta']),
    instrumental:
        new DeclensionByCount(singular: ['ljetom'], plural: ['ljetima']),
  );

  static final Noun obitelj = Noun(
    dictionary: 'obitelj',
    tags: [Tags.Human, Tags.Group],
    gender: Genders.Feminine,
    isAnimate: false,
    nominativ:
        new DeclensionByCount(singular: ['obitelj'], plural: ['obitelji']),
    genitiv:
        new DeclensionByCount(singular: ['obitelji'], plural: ['obitelji']),
    dativ:
        new DeclensionByCount(singular: ['obitelji'], plural: ['obiteljima']),
    akuzativ:
        new DeclensionByCount(singular: ['obitelj'], plural: ['obitelji']),
    lokativ:
        new DeclensionByCount(singular: ['obitelji'], plural: ['obiteljima']),
    vokativ:
        new DeclensionByCount(singular: ['obitelji'], plural: ['obitelji']),
    instrumental: new DeclensionByCount(
        singular: ['obitelji', 'obitelju'], plural: ['obiteljima']),
  );

  static final Noun mjesec = Noun(
    translationKey: 'noun_mjesec',
    dictionary: 'mjesec',
    tags: [Tags.Time, Tags.Concept],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['mjesec'], plural: ['mjeseci']),
    genitiv: new DeclensionByCount(singular: ['mjeseca'], plural: ['mjeseci']),
    dativ: new DeclensionByCount(singular: ['mjesecu'], plural: ['mjesecima']),
    akuzativ: new DeclensionByCount(singular: ['mjesec'], plural: ['mjeseci']),
    lokativ:
        new DeclensionByCount(singular: ['mjesecu'], plural: ['mjesecima']),
    vokativ: new DeclensionByCount(singular: ['mjesecu'], plural: ['mjeseci']),
    instrumental:
        new DeclensionByCount(singular: ['mjesecom'], plural: ['mjesecima']),
  );

  static final Noun djeca = Noun(
    translationKey: 'noun_dijete',
    dictionary: 'dijete/djeca',
    extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
    tags: [Tags.Human],
    gender: Genders.Neuter,
    isAnimate: true,
    nominativ: new DeclensionByCount(singular: ['dijete'], plural: ['djeca']),
    genitiv: new DeclensionByCount(singular: ['djeteta'], plural: ['djece']),
    dativ: new DeclensionByCount(singular: ['djetetu'], plural: ['djeci']),
    akuzativ: new DeclensionByCount(singular: ['dijete'], plural: ['djecu']),
    lokativ: new DeclensionByCount(singular: ['djetetu'], plural: ['djeci']),
    vokativ: new DeclensionByCount(singular: ['dijete'], plural: ['djeco']),
    instrumental:
        new DeclensionByCount(singular: ['djetetom'], plural: ['djecom']),
  );
}
