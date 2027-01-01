import 'package:navika/lang_data/tested_ability.dart';
import 'package:navika/models/enums.dart';

/// Text in the spelling and words of each dialect.
class DialectText {
  const DialectText({required this.serbian, this.croatian, this.bosnian});

  final String serbian;

  /// Null when the same as [serbian].
  final String? croatian;

  /// Null when the same as [croatian], or as [serbian] when that is null too.
  final String? bosnian;

  String of(DialectType dialect) => switch (dialect) {
        DialectType.Serbia => serbian,
        DialectType.Croatia => croatian ?? serbian,
        DialectType.Bosnia => bosnian ?? croatian ?? serbian,
      };
}

/// One preposition of a level. Its meaning is the translation
/// "prepMeaning_[key]".
class Preposition {
  const Preposition({
    required this.key,
    required this.ability,
    required this.text,
    required this.sentences,
  });

  /// Part of the saved progress, so don't change it.
  final String key;
  final TestedAbility ability;
  final DialectText text;

  /// Sentences that only this preposition of its level fits, with an
  /// underscore where it goes. The first one is its example in the notes and
  /// on the list. They are translated as "prepEx_[key]_1" and so on.
  ///
  /// Careful: progress is saved by place in this list. Add new ones at the
  /// end, and don't reorder or remove any.
  final List<DialectText> sentences;

  String get meaningKey => 'prepMeaning_$key';
  String translationKey(int sentence) => 'prepEx_${key}_${sentence + 1}';
}

/// Four prepositions that take the same case, drilled together.
class PrepositionLevel {
  const PrepositionLevel({
    required this.id,
    required this.caseType,
    required this.prepositions,
  });

  /// Part of the saved progress, so don't change it.
  final String id;
  final Cases caseType;
  final List<Preposition> prepositions;

  /// "kod · od · iz · do"
  String title(DialectType dialect) => prepositions
      .map((preposition) => preposition.text.of(dialect))
      .join(' · ');
}

const prepositionLevels = [
  PrepositionLevel(
    id: 'gen1',
    caseType: Cases.Gen,
    prepositions: [
      Preposition(
        key: 'kod',
        ability: TestedAbility.prepositionKod,
        text: DialectText(serbian: 'kod'),
        sentences: [
          DialectText(serbian: 'Spavam _ prijatelja.'),
          DialectText(serbian: 'Ručamo _ bake.'),
        ],
      ),
      Preposition(
        key: 'od',
        ability: TestedAbility.prepositionOd,
        text: DialectText(serbian: 'od'),
        sentences: [
          DialectText(serbian: 'Dobio sam pismo _ brata.'),
          DialectText(serbian: 'Ova torta je _ čokolade.'),
        ],
      ),
      Preposition(
        key: 'iz',
        ability: TestedAbility.prepositionIz,
        text: DialectText(serbian: 'iz'),
        sentences: [
          DialectText(serbian: 'Vadim knjigu _ torbe.'),
          DialectText(serbian: 'Moja prijateljica je _ Splita.'),
        ],
      ),
      Preposition(
        key: 'do',
        ability: TestedAbility.prepositionDo,
        text: DialectText(serbian: 'do'),
        sentences: [
          DialectText(serbian: 'Radim od jutra _ večeri.'),
          DialectText(serbian: 'Ovaj autobus vozi samo _ centra.'),
        ],
      ),
    ],
  ),
  PrepositionLevel(
    id: 'gen2',
    caseType: Cases.Gen,
    prepositions: [
      Preposition(
        key: 'bez',
        ability: TestedAbility.prepositionBez,
        text: DialectText(serbian: 'bez'),
        sentences: [
          DialectText(
            serbian: 'Pijem kafu _ šećera.',
            croatian: 'Pijem kavu _ šećera.',
            bosnian: 'Pijem kahvu _ šećera.',
          ),
          DialectText(serbian: 'Po kiši ne izlazim _ kišobrana.'),
        ],
      ),
      Preposition(
        key: 'iza',
        ability: TestedAbility.prepositionIza,
        text: DialectText(serbian: 'iza'),
        sentences: [
          DialectText(serbian: 'Sunce se krije _ oblaka.'),
          DialectText(serbian: 'Sakrio se _ drveta, pa ga ne vidim.'),
        ],
      ),
      Preposition(
        key: 'ispred',
        ability: TestedAbility.prepositionIspred,
        text: DialectText(serbian: 'ispred'),
        sentences: [
          DialectText(serbian: 'Ne vidim film jer stojiš _ televizora.'),
          DialectText(serbian: 'Otac hoda _ nas, a mi iza njega.'),
        ],
      ),
      Preposition(
        key: 'after',
        ability: TestedAbility.prepositionAfter,
        text: DialectText(serbian: 'posle', croatian: 'poslije'),
        sentences: [
          DialectText(serbian: 'Perem zube _ jela.'),
          DialectText(serbian: 'Umoran sam _ dugog puta.'),
        ],
      ),
    ],
  ),
  PrepositionLevel(
    id: 'dat',
    caseType: Cases.Dat,
    prepositions: [
      Preposition(
        key: 'prema',
        ability: TestedAbility.prepositionPrema,
        text: DialectText(serbian: 'prema'),
        sentences: [
          DialectText(serbian: 'Vozimo se _ moru.'),
          DialectText(
            serbian: 'On je uvek dobar _ životinjama.',
            croatian: 'On je uvijek dobar _ životinjama.',
          ),
        ],
      ),
      Preposition(
        key: 'unatoc',
        ability: TestedAbility.prepositionUnatoc,
        text: DialectText(
          serbian: 'uprkos',
          croatian: 'unatoč',
          bosnian: 'uprkos',
        ),
        sentences: [
          DialectText(serbian: 'Šetamo _ kiši.'),
          DialectText(
            serbian: 'Ona igra _ povredi.',
            croatian: 'Ona igra _ ozljedi.',
            bosnian: 'Ona igra _ povredi.',
          ),
        ],
      ),
      Preposition(
        key: 'nasuprot',
        ability: TestedAbility.prepositionNasuprot,
        text: DialectText(serbian: 'nasuprot'),
        sentences: [
          DialectText(serbian: 'Banka je _ pošti.'),
          DialectText(
            serbian: 'Za stolom sedim _ sestri.',
            croatian: 'Za stolom sjedim _ sestri.',
          ),
        ],
      ),
      Preposition(
        key: 'zahvaljujuci',
        ability: TestedAbility.prepositionZahvaljujuci,
        text: DialectText(serbian: 'zahvaljujući'),
        sentences: [
          DialectText(serbian: 'Položio sam ispit _ dobrom profesoru.'),
          DialectText(
            serbian: 'Pobedili smo _ odličnom golmanu.',
            croatian: 'Pobijedili smo _ odličnom vrataru.',
            bosnian: 'Pobijedili smo _ odličnom golmanu.',
          ),
        ],
      ),
    ],
  ),
  PrepositionLevel(
    id: 'aku',
    caseType: Cases.Aku,
    prepositions: [
      Preposition(
        key: 'uAku',
        ability: TestedAbility.prepositionUAccusative,
        text: DialectText(serbian: 'u'),
        sentences: [
          DialectText(
            serbian: 'Deca idu _ školu.',
            croatian: 'Djeca idu _ školu.',
          ),
          DialectText(
            serbian: 'Stavljam mleko _ frižider.',
            croatian: 'Stavljam mlijeko _ hladnjak.',
            bosnian: 'Stavljam mlijeko _ frižider.',
          ),
        ],
      ),
      Preposition(
        key: 'naAku',
        ability: TestedAbility.prepositionNaAccusative,
        text: DialectText(serbian: 'na'),
        sentences: [
          DialectText(
            serbian: 'Stavljam knjigu _ sto.',
            croatian: 'Stavljam knjigu _ stol.',
          ),
          DialectText(
            serbian: 'Svako leto idemo _ more.',
            croatian: 'Svako ljeto idemo _ more.',
          ),
        ],
      ),
      Preposition(
        key: 'za',
        ability: TestedAbility.prepositionZa,
        text: DialectText(serbian: 'za'),
        sentences: [
          DialectText(serbian: 'Kupujem poklon _ mamu.'),
          DialectText(serbian: 'Učim _ ispit.'),
        ],
      ),
      Preposition(
        key: 'kroz',
        ability: TestedAbility.prepositionKroz,
        text: DialectText(serbian: 'kroz'),
        sentences: [
          DialectText(serbian: 'Šetamo _ šumu.'),
          DialectText(
            serbian: 'Voz prolazi _ tunel.',
            croatian: 'Vlak prolazi _ tunel.',
            bosnian: 'Voz prolazi _ tunel.',
          ),
        ],
      ),
    ],
  ),
  PrepositionLevel(
    id: 'lok',
    caseType: Cases.Lok,
    prepositions: [
      Preposition(
        key: 'uLok',
        ability: TestedAbility.prepositionULocative,
        text: DialectText(serbian: 'u'),
        sentences: [
          DialectText(serbian: 'Moj brat radi _ banci.'),
          DialectText(
            serbian: 'Mleko je _ frižideru.',
            croatian: 'Mlijeko je _ hladnjaku.',
            bosnian: 'Mlijeko je _ frižideru.',
          ),
        ],
      ),
      Preposition(
        key: 'naLok',
        ability: TestedAbility.prepositionNaLocative,
        text: DialectText(serbian: 'na'),
        sentences: [
          DialectText(serbian: 'Čaša je _ stolu.'),
          DialectText(
            serbian: 'Celo leto smo _ moru.',
            croatian: 'Cijelo ljeto smo _ moru.',
          ),
        ],
      ),
      Preposition(
        key: 'o',
        ability: TestedAbility.prepositionO,
        text: DialectText(serbian: 'o'),
        sentences: [
          DialectText(serbian: 'Pričamo _ novom filmu.'),
          DialectText(
            serbian: 'Čitam knjigu _ istoriji.',
            croatian: 'Čitam knjigu _ povijesti.',
            bosnian: 'Čitam knjigu _ historiji.',
          ),
        ],
      ),
      Preposition(
        key: 'po',
        ability: TestedAbility.prepositionPo,
        text: DialectText(serbian: 'po'),
        sentences: [
          DialectText(serbian: 'Prepoznajem te _ glasu.'),
          DialectText(serbian: 'Kiša pada _ krovu.'),
        ],
      ),
    ],
  ),
  PrepositionLevel(
    id: 'ins',
    caseType: Cases.Ins,
    prepositions: [
      Preposition(
        key: 's',
        ability: TestedAbility.prepositionS,
        text: DialectText(serbian: 'sa', croatian: 's'),
        sentences: [
          DialectText(serbian: 'Pijem čaj _ medom.'),
          DialectText(
            serbian: 'Idem u bioskop _ prijateljem.',
            croatian: 'Idem u kino _ prijateljem.',
          ),
        ],
      ),
      Preposition(
        key: 'pod',
        ability: TestedAbility.prepositionPod,
        text: DialectText(serbian: 'pod'),
        sentences: [
          DialectText(serbian: 'Mačka spava _ stolom.'),
          DialectText(serbian: 'Po kiši hodamo _ kišobranom.'),
        ],
      ),
      Preposition(
        key: 'nad',
        ability: TestedAbility.prepositionNad,
        text: DialectText(serbian: 'nad'),
        sentences: [
          DialectText(
            serbian: 'Avion leti _ gradom.',
            croatian: 'Zrakoplov leti _ gradom.',
            bosnian: 'Avion leti _ gradom.',
          ),
          DialectText(
            serbian: 'Magla visi _ rekom.',
            croatian: 'Magla visi _ rijekom.',
          ),
        ],
      ),
      Preposition(
        key: 'medu',
        ability: TestedAbility.prepositionMedu,
        text: DialectText(serbian: 'među'),
        sentences: [
          DialectText(serbian: 'Ona je najbolja _ učenicima.'),
          DialectText(serbian: 'Neka ova tajna ostane _ nama.'),
        ],
      ),
    ],
  ),
];
