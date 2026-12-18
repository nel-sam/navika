import 'package:navika/constants.dart';
import 'package:navika/models/enums.dart';

/// An example sentence, the declined words between `**`, and the key of its
/// translation after `guideEx_`.
typedef DeclensionExample = ({String text, String translation});

/// How a declension table cell relates to the others.
enum DeclensionCellTag {
  none,

  /// Its endings match another cell of this table.
  same,

  /// It is the same as in the case named by [DeclensionTable.sameAs].
  sameAsCase,
}

/// One cell: an adjective and a noun, one per line, with the endings between
/// square brackets, e.g. `Brz[og] ps[a]`. A trailing `*` points to a note.
class DeclensionCell {
  const DeclensionCell(this.text, {this.tag = DeclensionCellTag.none});

  final String text;
  final DeclensionCellTag tag;

  List<String> get lines => text.split(' ');
}

/// The case's endings for each gender, in the singular and plural.
class DeclensionTable {
  const DeclensionTable({
    required this.feminine,
    required this.masculine,
    required this.neuter,
    this.sameAs,
    this.notes = const [],
  });

  /// Singular, then plural.
  final (DeclensionCell, DeclensionCell) feminine;
  final (DeclensionCell, DeclensionCell) masculine;
  final (DeclensionCell, DeclensionCell) neuter;

  /// The case whose forms the [DeclensionCellTag.sameAsCase] cells repeat:
  /// its badge letter, and the key of the legend that names it.
  final ({String letter, String legend})? sameAs;

  /// Keys of the footnotes; the first is marked `*`, the second `**`.
  final List<String> notes;

  List<DeclensionCell> get cells => [
        feminine.$1,
        masculine.$1,
        neuter.$1,
        feminine.$2,
        masculine.$2,
        neuter.$2,
      ];
}

/// A pronoun's example sentences, each with the key of its form ("short" or
/// "long"), or null when the pronoun has one form.
typedef DeclensionPronoun = ({
  PronounEnum pronoun,
  List<({String? form, String text})> lines,
});

/// Everything the guide shows for one case.
class DeclensionGuideContent {
  const DeclensionGuideContent({
    required this.caseType,
    required this.examples,
    required this.table,
    required this.pronouns,
    this.videoUrl = '',
    this.pronounNote,
  });

  final Cases caseType;
  final String videoUrl;
  final List<DeclensionExample> examples;
  final DeclensionTable table;

  /// The key of a sentence above the pronouns.
  final String? pronounNote;
  final List<DeclensionPronoun> pronouns;

  /// The intro on the hero card; `_` marks italic words.
  String get introKey => 'guideIntro_${caseType.name}';

  /// The cases in the guide's order.
  static const order = [
    Cases.Nom,
    Cases.Gen,
    Cases.Dat,
    Cases.Aku,
    Cases.Vok,
    Cases.Ins,
    Cases.Lok,
  ];

  /// Serbian is ekavian, and Croatian has words of its own, so some
  /// sentences change with the [dialect].
  static DeclensionGuideContent of(Cases caseType, DialectType dialect) {
    final serbian = dialect == DialectType.Serbia;
    final croatian = dialect == DialectType.Croatia;

    DeclensionPronoun one(PronounEnum pronoun, String text) =>
        (pronoun: pronoun, lines: [(form: null, text: text)]);
    DeclensionPronoun two(PronounEnum pronoun, String short, String long) => (
          pronoun: pronoun,
          lines: [(form: 'short', text: short), (form: 'long', text: long)],
        );

    const same = DeclensionCellTag.same;
    const sameAsCase = DeclensionCellTag.sameAsCase;
    final lijep = serbian ? 'Lep' : 'Lijep';
    final mlijek = serbian ? 'mlek' : 'mlijek';

    // Dativ and Lokativ decline alike.
    final dativLokativTable = DeclensionTable(
      feminine: (
        const DeclensionCell('Moj[oj] ruc[i]*'),
        const DeclensionCell('Moj[im] kuć[ama]', tag: sameAsCase),
      ),
      masculine: (
        const DeclensionCell('Brz[om] ps[u]', tag: same),
        const DeclensionCell('Brz[im] ps[ima]', tag: sameAsCase),
      ),
      neuter: (
        const DeclensionCell('Vruć[em]** mor[u]', tag: same),
        const DeclensionCell('Crn[im] mor[ima]', tag: sameAsCase),
      ),
      sameAs: (letter: 'I', legend: 'sameAsInst'),
      notes: const ['assibilation', 'softLettersOmEm'],
    );

    return switch (caseType) {
      Cases.Gen => DeclensionGuideContent(
          caseType: caseType,
          examples: [
            (text: 'Kraj **filma**', translation: 'gen1'),
            (
              text: 'Ne mogu ${serbian ? 'živeti' : 'živjeti'} **bez tebe**',
              translation: 'gen2',
            ),
            (text: 'Vrh **planine**', translation: 'gen3'),
            (text: 'Broj **telefona**', translation: 'gen4'),
            (text: 'Nema **problema**', translation: 'gen5'),
          ],
          table: const DeclensionTable(
            feminine: (
              DeclensionCell('Moj[e] kuć[e]'),
              DeclensionCell('Moj[ih] kuć[a]', tag: same),
            ),
            masculine: (
              DeclensionCell('Brz[og] ps[a]', tag: sameAsCase),
              DeclensionCell('Slatk[ih] pas[a]', tag: same),
            ),
            neuter: (
              DeclensionCell('Vruć[eg]* mor[a]', tag: same),
              DeclensionCell('Vruć[ih] mor[a]', tag: same),
            ),
            sameAs: (letter: 'A', legend: 'sameAsAkuz'),
            notes: ['softLettersOgEg'],
          ),
          pronounNote: 'longShortFormDesc',
          pronouns: [
            two(PronounEnum.I, 'On **me** plaši', 'On plaši **mene**'),
            two(PronounEnum.You, 'Evo **te**', 'Nisam spavala zbog **tebe**'),
            two(PronounEnum.He, 'Nema **ga** tu', 'Ona stoji iza **njega**'),
            one(PronounEnum.She, 'Josipa stoji iza **nje**'),
            one(PronounEnum.We, 'Oni su išli bez **nas**'),
            one(PronounEnum.You_Plural, 'On stoji između nas i **vas**'),
            two(PronounEnum.They_Ungendered, 'Ja **ih** se ne bojim',
                'Bojim se **njih**'),
          ],
        ),
      Cases.Dat => DeclensionGuideContent(
          caseType: caseType,
          examples: [
            (text: 'On je kupio igračku **sinu**', translation: 'dat1'),
            (
              text: '${serbian ? 'Uprkos' : 'Usprkos'} **bolesti**, '
                  'došao je na posao',
              translation: 'dat2',
            ),
            (text: 'Dao sam **mami** čaj', translation: 'dat3'),
          ],
          table: dativLokativTable,
          pronounNote: 'longShortFormDesc',
          pronouns: [
            two(PronounEnum.I, 'Objasni **mi** dativ',
                'Objasni dativ **meni**, molim te!'),
            two(
              PronounEnum.You,
              serbian ? 'Pokazaću **ti** nešto' : 'Ja ću **ti** pokazati nešto',
              serbian
                  ? 'Trebao sam da pokažem **tebi** nešto'
                  : 'Trebao sam pokazati **tebi** nešto',
            ),
            two(PronounEnum.He, 'Ja sam **mu** nešto poklonio',
                'Poklonio sam knjigu **njemu**'),
            two(PronounEnum.She, 'Nešto **joj** je rekao',
                'On je rekao **njoj** nešto'),
            two(
              PronounEnum.We,
              'Pokaži **nam** ${serbian ? 'gde' : 'gdje'} je pekara',
              'Daj to **nama**',
            ),
            two(
              PronounEnum.You_Plural,
              serbian ? 'Pokazaćemo **vam** grad' : 'Pokazat ćemo **vam** grad',
              serbian
                  ? 'Pokazaćemo grad **vama**'
                  : 'Pokazat ćemo grad **vama**',
            ),
            two(PronounEnum.They_Ungendered, 'Daj **im** naše knjige',
                'Daj naše knjige **njima**'),
            two(
              PronounEnum.Oneself,
              'Napravi **si** ${croatian ? 'kavu' : 'kafu'}',
              'Napravi ${croatian ? 'kavu' : 'kafu'} **sebi**',
            ),
          ],
        ),
      Cases.Aku => DeclensionGuideContent(
          caseType: caseType,
          videoUrl: RECOMMENDED_VIDEO_AKU,
          examples: [
            (text: 'Volim **svog psa**', translation: 'aku1'),
            (text: 'Vidiš li **veliku kuću**?', translation: 'aku2'),
            (
              text: 'Popijmo **toplo ${serbian ? 'mleko' : 'mlijeko'}**',
              translation: 'aku3',
            ),
          ],
          table: const DeclensionTable(
            feminine: (
              DeclensionCell('Moj[u] kuć[u]'),
              DeclensionCell('Moj[e] kuć[e]', tag: same),
            ),
            masculine: (
              DeclensionCell('Star[og] konj[a]*'),
              DeclensionCell('Star[e] konj[e]', tag: same),
            ),
            neuter: (
              DeclensionCell('Topl[o] piv[o]', tag: sameAsCase),
              DeclensionCell('Topl[a] piv[a]', tag: sameAsCase),
            ),
            sameAs: (letter: 'N', legend: 'sameAsNom'),
            notes: ['animateAkuzativ'],
          ),
          pronounNote: 'longShortFormDesc',
          pronouns: [
            two(PronounEnum.I, 'Čuješ li **me**?', 'Čuješ li **mene**?'),
            two(PronounEnum.You, 'Volim **te**', 'Ja volim **tebe**'),
            two(PronounEnum.He, 'Ona **ga** voli', 'Ona voli **njega**'),
            two(
              PronounEnum.She,
              croatian ? 'Ja **ju** volim' : 'Ja **je** volim',
              'Ja volim **nju**',
            ),
            one(PronounEnum.We, 'Oni znaju **nas**'),
            one(PronounEnum.You_Plural, 'Mi znamo **vas**'),
            two(PronounEnum.They_Ungendered, 'Vi **ih** ne znate',
                'Vi ne znate **njih**'),
          ],
        ),
      Cases.Vok => DeclensionGuideContent(
          caseType: caseType,
          examples: [
            (text: 'Hej, **Ivane**! (Ivan)', translation: 'vok1'),
            (text: '**Profesore**! Imam pitanje', translation: 'vok2'),
            (text: '**Sestro moja**, kako si?', translation: 'vok3'),
            (text: 'Dobar dan, **gospođo**.', translation: 'vok4'),
            (
              text: '${serbian ? 'Gde' : 'Gdje'} ideš, **Ana**?',
              translation: 'vok5',
            ),
            (text: '**Gospodine**, sve dobro?', translation: 'vok6'),
          ],
          table: DeclensionTable(
            feminine: (
              const DeclensionCell('Drag[a] žen[o]!'),
              const DeclensionCell('Drag[e] žen[e]!', tag: sameAsCase),
            ),
            masculine: (
              DeclensionCell('Pošten[i]* ${serbian ? 'čoveč' : 'čovječ'}[e]!'),
              const DeclensionCell('Drag[i] prijatelj[i]!', tag: sameAsCase),
            ),
            neuter: (
              const DeclensionCell('Plav[o] mor[e]!', tag: sameAsCase),
              const DeclensionCell('Plav[a] mor[a]!', tag: sameAsCase),
            ),
            sameAs: (letter: 'N', legend: 'sameAsNom'),
            notes: const ['mascSingVok'],
          ),
          pronounNote: 'vocativYouDesc',
          pronouns: [one(PronounEnum.You, 'Hej, **ti**!')],
        ),
      Cases.Ins => DeclensionGuideContent(
          caseType: caseType,
          videoUrl: RECOMMENDED_VIDEO_INST,
          examples: [
            (
              text: croatian
                  ? 'Juhu sam jeo **žlicom**'
                  : 'Supu sam jeo **kašikom**',
              translation: 'ins1',
            ),
            (text: 'Na posao idem **autom**', translation: 'ins2'),
            (text: 'Volim se baviti **sportom**', translation: 'ins3'),
            (text: 'Razgovaram **s prijateljem**', translation: 'ins4'),
            (text: 'Idem **sa ženom**', translation: 'ins5'),
            (text: 'Putujem **noću**', translation: 'ins6'),
          ],
          table: DeclensionTable(
            feminine: (
              const DeclensionCell('Moj[om] ljubav[i]*'),
              const DeclensionCell('Moj[im] kuć[ama]', tag: sameAsCase),
            ),
            masculine: (
              const DeclensionCell('Brz[im] ps[om]', tag: same),
              DeclensionCell('$lijep[im] jezic[ima]', tag: sameAsCase),
            ),
            neuter: (
              const DeclensionCell('Vruć[im] mor[em]**', tag: same),
              const DeclensionCell('Vruć[im] mor[ima]', tag: sameAsCase),
            ),
            sameAs: (letter: 'L', legend: 'sameAsLok'),
            notes: const ['instrumentalFemSing', 'softLettersNounEm'],
          ),
          pronounNote: 'saMnomDesc',
          pronouns: [
            one(PronounEnum.I, 'Ti ideš sa **mnom**'),
            one(
              PronounEnum.You,
              serbian ? 'Pevaću s **tobom**' : 'Ja ću pjevati s **tobom**',
            ),
            one(PronounEnum.He, 'Ja radim zajedno s **njim**'),
            one(PronounEnum.She, 'Josip će putovati s **njom**'),
            one(
              PronounEnum.We,
              croatian ? 'Trebaš ići s **nama**' : 'Treba da ideš s **nama**',
            ),
            one(PronounEnum.You_Plural, 'Ivan mora pričati s **vama**'),
            one(PronounEnum.They_Ungendered, 'Zoran želi ići s **njima**'),
            one(PronounEnum.Oneself, 'Ponesi to sa **sobom**'),
          ],
        ),
      Cases.Lok => DeclensionGuideContent(
          caseType: caseType,
          videoUrl: RECOMMENDED_VIDEO_LOK,
          examples: [
            (text: 'Ova priča govori **o njemu**', translation: 'lok1'),
            (
              text: 'On gleda film **${serbian ? 'u bioskopu' : 'u kinu'}**',
              translation: 'lok2',
            ),
            (text: 'Živim **u gradu**', translation: 'lok3'),
            (text: '**U kuhinji** ima mnogo hrane', translation: 'lok4'),
            (text: 'Mi smo **u restoranu**', translation: 'lok5'),
          ],
          table: dativLokativTable,
          pronouns: [
            one(PronounEnum.I, 'Ova knjiga je o **meni**'),
            one(PronounEnum.You, 'Ja mislim o **tebi**'),
            one(PronounEnum.He, 'Ona se brine o **njemu**'),
            one(PronounEnum.She, 'On samo priča o **njoj**'),
            one(PronounEnum.We, 'Ona kaže nešto o **nama**'),
            one(PronounEnum.You_Plural, 'Ja ne znam ništa o **vama**'),
            one(PronounEnum.They_Ungendered, 'Hoćemo govoriti o **njima**'),
            one(PronounEnum.Oneself, 'I o **sebi** isto'),
          ],
        ),
      _ => DeclensionGuideContent(
          caseType: Cases.Nom,
          videoUrl: RECOMMENDED_VIDEO_NOM,
          examples: [
            (text: '**Ja** sam **Denis**', translation: 'nom1'),
            (text: 'Moja **žena** je **učiteljica**', translation: 'nom2'),
            (
              text: serbian
                  ? '**Belo** je kao **mleko**'
                  : '**Bijelo** je kao **mlijeko**',
              translation: 'nom3',
            ),
            (
              text: '**${serbian ? 'Mleko' : 'Mlijeko'}** je ukusnije nego '
                  '**limunada**',
              translation: 'nom4',
            ),
          ],
          table: DeclensionTable(
            feminine: (
              const DeclensionCell('Moj[a] kuć[a]'),
              const DeclensionCell('Moj[e] kuć[e]'),
            ),
            masculine: (
              DeclensionCell('$lijep[i] jezik'),
              DeclensionCell('$lijep[i] jezic[i]'),
            ),
            neuter: (
              DeclensionCell('Vruć[e] $mlijek[o]'),
              DeclensionCell('Vruć[a] $mlijek[a]'),
            ),
          ),
          pronouns: [
            one(PronounEnum.I, '**Ja** sam Azat'),
            one(PronounEnum.You, '${croatian ? 'Tko' : 'Ko'} si **ti**?'),
            one(PronounEnum.He, '**On** je Bosanac'),
            one(PronounEnum.She, '**Ona** uči hrvatski'),
            one(PronounEnum.We, '**Mi** plivamo'),
            one(PronounEnum.You_Plural, 'Govorite li **vi** engleski?'),
            one(PronounEnum.They_Ungendered, '**Oni** plivaju u moru'),
          ],
        ),
    };
  }
}
