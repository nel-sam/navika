import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';

class CardinalNumbersBank {
  static final Adjective jedan = Adjective(
    dictionary: 'jedan',
    nominativ: Declension(
        masculine: DeclensionByGender(singular: ['jedan'], plural: ['jedni']),
        feminine: DeclensionByGender(singular: ['jedna'], plural: ['jedne']),
        neuter: DeclensionByGender(singular: ['jedno'], plural: ['jedna'])),
    akuzativ: Declension(
        masculine: DeclensionByGender(singular: ['jedan'], plural: ['jedne']),
        feminine: DeclensionByGender(singular: ['jednu'], plural: ['jedne']),
        neuter: DeclensionByGender(singular: ['jedno'], plural: ['jedna'])),
    instrumental: Declension(
        masculine: DeclensionByGender(
            singular: ['jednim'], plural: ['jednim', 'jednima']),
        feminine: DeclensionByGender(
            singular: ['jednom'], plural: ['jednim', 'jednima']),
        neuter: DeclensionByGender(
            singular: ['jednim'], plural: ['jednim', 'jednima'])),
    lokativ: Declension(
        masculine: DeclensionByGender(
            singular: ['jednom', 'jednome', 'jednomu'],
            plural: ['jednim', 'jednima']),
        feminine: DeclensionByGender(
            singular: ['jednoj'], plural: ['jednim', 'jednima']),
        neuter: DeclensionByGender(
            singular: ['jednom', 'jednome', 'jednomu'],
            plural: ['jednim', 'jednima'])),
    genitiv: Declension(
      masculine: DeclensionByGender(
          singular: ['jednog', 'jednoga'], plural: ['jednih']),
      feminine: DeclensionByGender(singular: ['jedne'], plural: ['jednih']),
      neuter: DeclensionByGender(
          singular: ['jednog', 'jednoga'], plural: ['jednih']),
    ),
    vokativ: Declension(
        masculine: DeclensionByGender(singular: ['jedan'], plural: ['jedni']),
        feminine: DeclensionByGender(singular: ['jedna'], plural: ['jedne']),
        neuter: DeclensionByGender(singular: ['jedno'], plural: ['jedna'])),
  );

  /// "Two" in [dialect]: its feminine is "dve" in Serbian, "dvije" in
  /// Croatian and Bosnian.
  static Adjective dva(DialectType dialect) =>
      dialect == DialectType.Serbia ? _dvaEkavian : _dvaIjekavian;

  static final Adjective _dvaEkavian = _dva(isSerbian: true);
  static final Adjective _dvaIjekavian = _dva(isSerbian: false);

  static Adjective _dva({required bool isSerbian}) {
    final dve = isSerbian ? 'dve' : 'dvije';
    final dvema = isSerbian ? 'dvema' : 'dvjema';
    return Adjective(
      dictionary: 'dva',
      nominativ: Declension(
        masculine: DeclensionByGender(singular: ['dva'], plural: ['dva']),
        feminine: DeclensionByGender(singular: [dve], plural: [dve]),
        neuter: DeclensionByGender(singular: ['dva'], plural: ['dva']),
      ),
      akuzativ: Declension(
        masculine: DeclensionByGender(singular: ['dva'], plural: ['dva']),
        feminine: DeclensionByGender(singular: [dve], plural: [dve]),
        neuter: DeclensionByGender(singular: ['dva'], plural: ['dva']),
      ),
      instrumental: Declension(
        masculine: DeclensionByGender(singular: ['dvama'], plural: ['dvama']),
        feminine: DeclensionByGender(singular: [dvema], plural: [dvema]),
        neuter: DeclensionByGender(singular: ['dvama'], plural: ['dvama']),
      ),
      genitiv: Declension(
        masculine: DeclensionByGender(singular: ['dvaju'], plural: ['dvaju']),
        feminine: DeclensionByGender(singular: ['dviju'], plural: ['dviju']),
        neuter: DeclensionByGender(singular: ['dvaju'], plural: ['dvaju']),
      ),
    );
  }

  static final Adjective tri = Adjective(dictionary: 'tri');
  static final Adjective cetiri = Adjective(dictionary: 'četiri');
  static final Adjective pet = Adjective(dictionary: 'pet');
  static final Adjective sest = Adjective(dictionary: 'šest');
  static final Adjective sedam = Adjective(dictionary: 'sedam');
  static final Adjective osam = Adjective(dictionary: 'osam');
  static final Adjective devet = Adjective(dictionary: 'devet');
  static final Adjective deset = Adjective(dictionary: 'deset');
  static final Adjective jedanaest = Adjective(dictionary: 'jedanaest');
  static final Adjective dvanaest = Adjective(dictionary: 'dvanaest');
  static final Adjective trinaest = Adjective(dictionary: 'trinaest');
  static final Adjective cetrnaest = Adjective(dictionary: 'četrnaest');
  static final Adjective petnaest = Adjective(dictionary: 'petnaest');
  static final Adjective sesnaest = Adjective(dictionary: 'šesnaest');
  static final Adjective sedamnaest = Adjective(dictionary: 'sedamnaest');
  static final Adjective osamnaest = Adjective(dictionary: 'osamnaest');
  static final Adjective devetnaest = Adjective(dictionary: 'devetnaest');
  static final Adjective dvadeset = Adjective(dictionary: 'dvadeset');
  static final Adjective dvadesetijedan =
      Adjective(dictionary: 'dvadeset i jedan');

  /// What each number above counts, by its dictionary form.
  static const values = {
    'jedan': 1,
    'dva': 2,
    'tri': 3,
    'četiri': 4,
    'pet': 5,
    'šest': 6,
    'sedam': 7,
    'osam': 8,
    'devet': 9,
    'deset': 10,
    'jedanaest': 11,
    'dvanaest': 12,
    'trinaest': 13,
    'četrnaest': 14,
    'petnaest': 15,
    'šesnaest': 16,
    'sedamnaest': 17,
    'osamnaest': 18,
    'devetnaest': 19,
    'dvadeset': 20,
    'dvadeset i jedan': 21,
  };

  /// Whether the noun after [count] is singular: the same case as the number
  /// after 1, 21, 31…, and the genitive singular after 2 to 4, 22 to 24…
  static bool takesSingularNoun(int count) {
    final lastDigit = count % 10;
    final isTeen = count % 100 >= 11 && count % 100 <= 14;
    return !isTeen && lastDigit >= 1 && lastDigit <= 4;
  }
}
