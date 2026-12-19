import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/utilities/navika_helpers.dart';

class NounsEkavian {
  static final Noun mesto = Noun(
    dictionary: 'mesto',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['mesto'], plural: ['mesta']),
    genitiv: new DeclensionByCount(singular: ['mesta'], plural: ['mesta']),
    dativ: new DeclensionByCount(singular: ['mestu'], plural: ['mestima']),
    akuzativ: new DeclensionByCount(singular: ['mesto'], plural: ['mesta']),
    lokativ: new DeclensionByCount(singular: ['mestu'], plural: ['mestima']),
    vokativ: new DeclensionByCount(singular: ['mesto'], plural: ['mesta']),
    instrumental:
        new DeclensionByCount(singular: ['mestom'], plural: ['mestima']),
  );

  static final Noun kafa = Noun(
    dictionary: 'kafa',
    tags: [Tags.Food, Tags.Drink],
    gender: Genders.Feminine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['kafa'], plural: ['kafe']),
    akuzativ: new DeclensionByCount(singular: ['kafu'], plural: ['kafe']),
    instrumental:
        new DeclensionByCount(singular: ['kafom'], plural: ['kafama']),
    lokativ: new DeclensionByCount(singular: ['kafi'], plural: ['kafama']),
    dativ: new DeclensionByCount(singular: ['kafi'], plural: ['kafama']),
    genitiv: new DeclensionByCount(singular: ['kafe'], plural: ['kafa']),
    vokativ: new DeclensionByCount(singular: ['kafo'], plural: ['kafe']),
  );

  // Šta is not a noun but the Noun class best represents it
  static final Noun sta = Noun(
    dictionary: 'šta',
    tags: [Tags.FlatSurface, Tags.Furniture, Tags.Portable],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['šta'], plural: ['šta']),
    akuzativ: new DeclensionByCount(singular: ['šta'], plural: ['šta']),
    instrumental: new DeclensionByCount(singular: ['čime'], plural: ['čime']),
    lokativ: new DeclensionByCount(singular: ['čemu'], plural: ['čemu']),
    dativ: new DeclensionByCount(singular: ['čemu'], plural: ['čemu']),
    genitiv: new DeclensionByCount(singular: ['čega'], plural: ['čega']),
    vokativ: new DeclensionByCount(singular: [''], plural: ['']),
  );

  static final Noun covek = Noun(
    translationKey: 'noun_covjek',
    dictionary: 'čovek/ljudi',
    extraInfo: N.t('extrainfo_covjek_plural_is_ljudi'),
    tags: [Tags.Human],
    gender: Genders.Masculine,
    isAnimate: true,
    nominativ: new DeclensionByCount(singular: ['čovek'], plural: ['ljudi']),
    genitiv: new DeclensionByCount(singular: ['čoveka'], plural: ['ljudi']),
    dativ: new DeclensionByCount(singular: ['čoveku'], plural: ['ljudima']),
    akuzativ: new DeclensionByCount(singular: ['čoveka'], plural: ['ljude']),
    lokativ: new DeclensionByCount(singular: ['čoveku'], plural: ['ljudima']),
    vokativ: new DeclensionByCount(singular: ['čoveče'], plural: ['ljudi']),
    instrumental:
        new DeclensionByCount(singular: ['čovekom'], plural: ['ljudima']),
  );

  static final Noun stol = Noun(
    dictionary: 'sto',
    tags: [Tags.FlatSurface, Tags.Furniture, Tags.Portable],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['sto'], plural: ['stolovi']),
    akuzativ: new DeclensionByCount(singular: ['sto'], plural: ['stolove']),
    instrumental:
        new DeclensionByCount(singular: ['stolom'], plural: ['stolovima']),
    lokativ: new DeclensionByCount(singular: ['stolu'], plural: ['stolovima']),
    dativ: new DeclensionByCount(singular: ['stolu'], plural: ['stolovima']),
    genitiv: new DeclensionByCount(singular: ['stola'], plural: ['stolova']),
    vokativ: new DeclensionByCount(singular: ['stole'], plural: ['stolovi']),
  );

  static final Noun avion = Noun(
    dictionary: 'avion',
    tags: [Tags.Vehicle],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['avion'], plural: ['avioni']),
    genitiv: new DeclensionByCount(singular: ['aviona'], plural: ['aviona']),
    dativ: new DeclensionByCount(singular: ['avionu'], plural: ['avionima']),
    akuzativ: new DeclensionByCount(singular: ['avion'], plural: ['avione']),
    lokativ: new DeclensionByCount(singular: ['avionu'], plural: ['avionima']),
    vokativ: new DeclensionByCount(singular: ['avione'], plural: ['avioni']),
    instrumental:
        new DeclensionByCount(singular: ['avionom'], plural: ['avionima']),
  );

  static final Noun devojka = Noun(
    dictionary: 'devojka',
    tags: [Tags.Human],
    gender: Genders.Feminine,
    isAnimate: true,
    nominativ:
        new DeclensionByCount(singular: ['devojka'], plural: ['devojke']),
    genitiv: new DeclensionByCount(singular: ['devojke'], plural: ['devojaka']),
    dativ: new DeclensionByCount(singular: ['devojci'], plural: ['devojkama']),
    akuzativ: new DeclensionByCount(singular: ['devojku'], plural: ['devojke']),
    lokativ:
        new DeclensionByCount(singular: ['devojci'], plural: ['devojkama']),
    vokativ: new DeclensionByCount(singular: ['devojko'], plural: ['devojke']),
    instrumental:
        new DeclensionByCount(singular: ['devojkom'], plural: ['devojkama']),
  );

  static final Noun leto = Noun(
    dictionary: 'leto',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['leto'], plural: ['leta']),
    genitiv: new DeclensionByCount(singular: ['leta'], plural: ['leta']),
    dativ: new DeclensionByCount(singular: ['letu'], plural: ['letima']),
    akuzativ: new DeclensionByCount(singular: ['leto'], plural: ['leta']),
    lokativ: new DeclensionByCount(singular: ['letu'], plural: ['letima']),
    vokativ: new DeclensionByCount(singular: ['leto'], plural: ['leta']),
    instrumental:
        new DeclensionByCount(singular: ['letom'], plural: ['letima']),
  );

  static final Noun mesec = Noun(
    translationKey: 'noun_mjesec',
    dictionary: 'mesec',
    tags: [Tags.Time, Tags.Concept],
    gender: Genders.Masculine,
    isAnimate: false,
    nominativ: new DeclensionByCount(singular: ['mesec'], plural: ['meseci']),
    genitiv: new DeclensionByCount(singular: ['meseca'], plural: ['meseci']),
    dativ: new DeclensionByCount(singular: ['mesecu'], plural: ['mesecima']),
    akuzativ: new DeclensionByCount(singular: ['mesec'], plural: ['meseci']),
    lokativ: new DeclensionByCount(singular: ['mesecu'], plural: ['mesecima']),
    vokativ: new DeclensionByCount(singular: ['mesecu'], plural: ['meseci']),
    instrumental:
        new DeclensionByCount(singular: ['mesecom'], plural: ['mesecima']),
  );

  static final Noun deca = Noun(
    translationKey: 'noun_dijete',
    dictionary: 'dete/deca',
    extraInfo: N.t('extrainfo_djeca_declines_like_feminine_singular'),
    tags: [Tags.Human],
    gender: Genders.Neuter,
    isAnimate: true,
    nominativ: new DeclensionByCount(singular: ['dete'], plural: ['deca']),
    genitiv: new DeclensionByCount(singular: ['deteta'], plural: ['dece']),
    dativ: new DeclensionByCount(singular: ['detetu'], plural: ['deci']),
    akuzativ: new DeclensionByCount(singular: ['dete'], plural: ['decu']),
    lokativ: new DeclensionByCount(singular: ['detetu'], plural: ['deci']),
    vokativ: new DeclensionByCount(singular: ['dete'], plural: ['deco']),
    instrumental:
        new DeclensionByCount(singular: ['detetom'], plural: ['decom']),
  );

  static final Noun prolece = Noun(
    dictionary: 'proleće',
    tags: [Tags.Season, Tags.Weather],
    gender: Genders.Neuter,
    isAnimate: false,
    nominativ:
        new DeclensionByCount(singular: ['proleće'], plural: ['proleća']),
    genitiv: new DeclensionByCount(singular: ['proleća'], plural: ['proleća']),
    dativ: new DeclensionByCount(singular: ['proleću'], plural: ['prolećima']),
    akuzativ: new DeclensionByCount(singular: ['proleće'], plural: ['proleća']),
    lokativ:
        new DeclensionByCount(singular: ['proleću'], plural: ['prolećima']),
    vokativ: new DeclensionByCount(singular: ['proleće'], plural: ['proleća']),
    instrumental:
        new DeclensionByCount(singular: ['prolećem'], plural: ['prolećima']),
  );
}
