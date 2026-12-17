import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// What the case menus show for one case.
class CaseInfo {
  const CaseInfo({
    required this.caseType,
    required this.name,
    required this.motifAsset,
    required this.croatianQuestion,
    required this.serbianQuestion,
    this.headerPatternAsset,
  });

  final Cases caseType;

  /// The case's own name, e.g. "Genitiv".
  final String name;
  final String motifAsset;

  /// The motif drawn with fewer stitches, for 32 px and below.
  String get smallMotifAsset =>
      motifAsset.replaceFirst('-motif.svg', '-motif-small.svg');

  /// The case questions, e.g. "koga? čega?". Croatian and Serbian/Bosnian
  /// spell some of them differently.
  final String croatianQuestion;
  final String serbianQuestion;

  /// A textile pattern for the case menu's header; without one the motif is
  /// repeated.
  final String? headerPatternAsset;

  String question(DialectType dialect) =>
      dialect == DialectType.Croatia ? croatianQuestion : serbianQuestion;

  /// What the case is for, in a few words, e.g. "of, without".
  String get meaning => N.t('caseMeaning_${caseType.name}');

  /// One sentence on when to use it; may hold **bold** words.
  String get summary => N.t('caseSummary_${caseType.name}');

  /// The longer explanation for the coach tip.
  String get description => N.t(switch (caseType) {
        Cases.Gen => 'genitiveDescription',
        Cases.Dat => 'dativDescription',
        Cases.Aku => 'akuzativDescription',
        Cases.Vok => 'vokativDescription',
        Cases.Lok => 'lokativDescription',
        Cases.Ins => 'instrumentalDescription',
        _ => 'nominativDescription',
      });

  /// The exercise types its menu offers, in menu order. The nominative's
  /// pronouns are the easiest, so they come first there.
  List<ExerciseTypes> get exerciseTypes => caseType == Cases.Nom
      ? const [
          ExerciseTypes.case_personal_pronouns,
          ExerciseTypes.case_nouns,
          ExerciseTypes.case_adjectives,
          ExerciseTypes.case_nouns_and_adjectives,
        ]
      : const [
          ExerciseTypes.case_nouns,
          ExerciseTypes.case_personal_pronouns,
          ExerciseTypes.case_adjectives,
          ExerciseTypes.case_nouns_and_adjectives,
        ];

  static CaseInfo of(Cases caseType) =>
      all.firstWhere((info) => info.caseType == caseType);

  /// The seven cases in their traditional order.
  static const all = [
    CaseInfo(
      caseType: Cases.Nom,
      name: 'Nominativ',
      motifAsset: 'assets/case-motifs/case-1-nominative-motif.svg',
      croatianQuestion: 'tko? što?',
      serbianQuestion: 'ko? šta?',
    ),
    CaseInfo(
      caseType: Cases.Gen,
      name: 'Genitiv',
      motifAsset: 'assets/case-motifs/case-2-genitive-motif.svg',
      croatianQuestion: 'koga? čega?',
      serbianQuestion: 'koga? čega?',
      headerPatternAsset: 'assets/genitive/genitive-header-pattern.svg',
    ),
    CaseInfo(
      caseType: Cases.Dat,
      name: 'Dativ',
      motifAsset: 'assets/case-motifs/case-3-dative-motif.svg',
      croatianQuestion: 'komu? čemu?',
      serbianQuestion: 'kome? čemu?',
    ),
    CaseInfo(
      caseType: Cases.Aku,
      name: 'Akuzativ',
      motifAsset: 'assets/case-motifs/case-4-accusative-motif.svg',
      croatianQuestion: 'koga? što?',
      serbianQuestion: 'koga? šta?',
    ),
    CaseInfo(
      caseType: Cases.Vok,
      name: 'Vokativ',
      motifAsset: 'assets/case-motifs/case-5-vocative-motif.svg',
      croatianQuestion: 'oj!',
      serbianQuestion: 'oj!',
    ),
    CaseInfo(
      caseType: Cases.Lok,
      name: 'Lokativ',
      motifAsset: 'assets/case-motifs/case-6-locative-motif.svg',
      croatianQuestion: 'o komu? o čemu?',
      serbianQuestion: 'o kome? o čemu?',
    ),
    CaseInfo(
      caseType: Cases.Ins,
      name: 'Instrumental',
      motifAsset: 'assets/case-motifs/case-7-instrumental-motif.svg',
      croatianQuestion: 's kim? čime?',
      serbianQuestion: 's kim? čime?',
    ),
  ];
}
