import 'package:navika/models/enums.dart';

class SbcLabels {
  static String cyrillic = 'Ћирилица';

  static String coach = 'Trener';
  static String cases = 'Padeži';
  static String verbs = 'Glagoli';
  static String justTables = 'Tabele';
  static String grammarGuide = 'Vodič za gramatiku';
  static String declensionGuide = 'Vodič za padeže';
  static String nouns = 'Imenice';
  static String numbers = 'Brojevi';
  static String ordinalNumbers = 'Redni brojevi';
  static String counting = 'Brojanje'; // TODO: Confirm this is correct
  static String allCases = 'Svi padeži';
  final DialectType dialect;

  SbcLabels(this.dialect);

  String get adjectives {
    if (dialect == DialectType.Serbia) return 'Pridevi';

    return 'Pridjevi';
  }

  String get exerciseType {
    if (dialect == DialectType.Serbia) return 'Vrsta vežbe';
    return 'Vrsta vježbe';
  }

  String get nounsAndAdjectives {
    return "$nouns i ${adjectives.toLowerCase()}";
  }

  String get practiceDaily {
    if (dialect == DialectType.Serbia) return 'Vežbaj svaki dan';

    return 'Vježbaj svaki dan';
  }

  String get presentTense => 'Sadašnje $_tense';

  String get pastTense => 'Prošlo $_tense';

  String get futureTense => 'Buduće $_tense';

  String get _tense => dialect == DialectType.Serbia ? 'vreme' : 'vrijeme';

  String get personalPronouns {
    if (dialect == DialectType.Serbia) return 'Lične zamenice';

    return 'Osobne zamjenice';
  }

  String get prepositions =>
      dialect == DialectType.Serbia ? 'Predlozi' : 'Prijedlozi';

  String get specificWords {
    if (dialect == DialectType.Serbia) return 'Određene reči';

    return 'Određene riječi';
  }

  String get wordOrder {
    if (dialect == DialectType.Serbia) return 'Red reči';

    return 'Poredak riječi';
  }
}
