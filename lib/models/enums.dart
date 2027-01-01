/// The names are part of saved progress: renaming one loses it.
enum Cases {
  Ins,
  Nom,
  Aku,
  Vok,
  Lok,
  Gen,
  Dat,
  All,
  Unspecified,
}

enum DialectType {
  Croatia,
  Bosnia,
  Serbia,
}

enum ExerciseTypes {
  unspecified,
  verb_Present,
  verb_Present_Irregular,
  verb_Simple_Past,
  verb_Simple_Past_Irregular,
  verb_reflexive,
  case_nouns,
  case_adjectives,
  case_nouns_and_adjectives,
  case_personal_pronouns,
  numbers_counting,
  numbers_ordinal,
}

enum Genders {
  Masculine,
  Feminine,
  Neuter,
  Unspecific,
}

enum Plurality {
  Inherited,
  Plural,
  Singular,
}

enum PronounEnum {
  I,
  You,
  He,
  She,
  We,
  You_Plural,
  They_Ungendered,
  They_Masc,
  They_Fem,
  Oneself,
}

enum SettingsKeys {
  isFirstTime,
  autoNextQuestion,
  dialectType,
}

enum Tags {
  NaturalFeature,
  FlatSurface,
  Instrument,
  WorkPlace,
  Furniture,
  BodyPart,
  Portable,
  Location,
  Alcohol,
  Activity,
  Vehicle,
  Emotion,
  Country,
  Weather,
  Health,
  Season,
  Animal,
  Adult,
  Drink,
  Thing,
  Human,
  Group,
  Food,
  Pet,
  Time,
  Building,
  Name,
  Concept,
}

enum VerbPerfectiveTypes {
  Perfective,
  Imperfective,
  Unspecified,
}
