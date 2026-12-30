import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:nrs_flutter_lib/themes.dart';

/// The colors of one grammatical case: a soft [container] for its menu tile
/// and an [accent] for its text, progress bar and hero card stitching.
@immutable
class CaseColors {
  const CaseColors({required this.container, required this.accent});

  final Color container;
  final Color accent;

  static CaseColors lerp(CaseColors a, CaseColors b, double t) => CaseColors(
        container: Color.lerp(a.container, b.container, t)!,
        accent: Color.lerp(a.accent, b.accent, t)!,
      );
}

/// Colors that ColorScheme has no role for.
@immutable
class NavikaThemeColors extends ThemeExtension<NavikaThemeColors> {
  const NavikaThemeColors({
    required this.masculine,
    required this.feminine,
    required this.neuter,
    required this.equalItem,
    required this.hintedCorrect,
    required this.onHintedCorrect,
    required this.heroLedge,
    required this.numbersContainer,
    required this.onNumbersContainer,
    required this.numbersLedge,
    required this.numbersAccent,
    required this.numbersProgress,
    required this.tensTile,
    required this.verbsStitch,
    required this.cases,
  });

  /// Grammatical gender colors, for gender icons and declension endings.
  final Color masculine;
  final Color feminine;
  final Color neuter;

  /// Declension table cells whose forms are the same as another cell's.
  final Color equalItem;

  /// An answer finished with the help of a hint.
  final Color hintedCorrect;
  final Color onHintedCorrect;

  /// The slab under the dark hero cards.
  final Color heroLedge;

  /// The Numbers tile on the main menu and the number tiles in the guide,
  /// with the slab under them.
  final Color numbersContainer;
  final Color onNumbersContainer;
  final Color numbersLedge;

  /// Numbers on the dark hero cards and tiles.
  final Color numbersAccent;

  /// Number accents on the page itself, like the session progress.
  final Color numbersProgress;

  /// The tiles of 20, 30, 40… in the number guide; holds white text.
  final Color tensTile;

  /// The stitching on the verb hero cards.
  final Color verbsStitch;

  /// One entry per case, [Cases.All] included.
  final Map<Cases, CaseColors> cases;

  static NavikaThemeColors of(BuildContext context) =>
      Theme.of(context).extension<NavikaThemeColors>()!;

  /// The ending that a form adds to its stem, in charts and examples.
  Color get ending => caseColors(Cases.Gen).accent;

  /// The colors of [caseType]; the all-cases colors for anything unknown.
  CaseColors caseColors(Cases caseType) => cases[caseType] ?? cases[Cases.All]!;

  /// A case's accent for text on the dark hero cards, which are dark in both
  /// themes: the dark theme's accent.
  Color heroCaseAccent(Cases caseType) =>
      (_darkCases[caseType] ?? _darkCases[Cases.All]!).accent;

  @override
  NavikaThemeColors copyWith({
    Color? masculine,
    Color? feminine,
    Color? neuter,
    Color? equalItem,
    Color? hintedCorrect,
    Color? onHintedCorrect,
    Color? heroLedge,
    Color? numbersContainer,
    Color? onNumbersContainer,
    Color? numbersLedge,
    Color? numbersAccent,
    Color? numbersProgress,
    Color? tensTile,
    Color? verbsStitch,
    Map<Cases, CaseColors>? cases,
  }) =>
      NavikaThemeColors(
        masculine: masculine ?? this.masculine,
        feminine: feminine ?? this.feminine,
        neuter: neuter ?? this.neuter,
        equalItem: equalItem ?? this.equalItem,
        hintedCorrect: hintedCorrect ?? this.hintedCorrect,
        onHintedCorrect: onHintedCorrect ?? this.onHintedCorrect,
        heroLedge: heroLedge ?? this.heroLedge,
        numbersContainer: numbersContainer ?? this.numbersContainer,
        onNumbersContainer: onNumbersContainer ?? this.onNumbersContainer,
        numbersLedge: numbersLedge ?? this.numbersLedge,
        numbersAccent: numbersAccent ?? this.numbersAccent,
        numbersProgress: numbersProgress ?? this.numbersProgress,
        tensTile: tensTile ?? this.tensTile,
        verbsStitch: verbsStitch ?? this.verbsStitch,
        cases: cases ?? this.cases,
      );

  @override
  NavikaThemeColors lerp(covariant NavikaThemeColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return NavikaThemeColors(
      masculine: mix(masculine, other.masculine),
      feminine: mix(feminine, other.feminine),
      neuter: mix(neuter, other.neuter),
      equalItem: mix(equalItem, other.equalItem),
      hintedCorrect: mix(hintedCorrect, other.hintedCorrect),
      onHintedCorrect: mix(onHintedCorrect, other.onHintedCorrect),
      heroLedge: mix(heroLedge, other.heroLedge),
      numbersContainer: mix(numbersContainer, other.numbersContainer),
      onNumbersContainer: mix(onNumbersContainer, other.onNumbersContainer),
      numbersLedge: mix(numbersLedge, other.numbersLedge),
      numbersAccent: mix(numbersAccent, other.numbersAccent),
      numbersProgress: mix(numbersProgress, other.numbersProgress),
      tensTile: mix(tensTile, other.tensTile),
      verbsStitch: mix(verbsStitch, other.verbsStitch),
      cases: {
        for (final entry in cases.entries)
          entry.key: CaseColors.lerp(
            entry.value,
            other.cases[entry.key] ?? entry.value,
            t,
          ),
      },
    );
  }
}

/// The threads of one kind of drill: the hero card's [stitch] and [mastery]
/// pills, and the session [progress] on the page.
@immutable
class DrillThreads {
  const DrillThreads({
    required this.stitch,
    required this.mastery,
    required this.progress,
  });

  final Color stitch;
  final Color mastery;
  final Color progress;

  static DrillThreads lerp(DrillThreads a, DrillThreads b, double t) =>
      DrillThreads(
        stitch: Color.lerp(a.stitch, b.stitch, t)!,
        mastery: Color.lerp(a.mastery, b.mastery, t)!,
        progress: Color.lerp(a.progress, b.progress, t)!,
      );
}

/// The fill, border and text of an answer option in one state.
@immutable
class ChoiceColors {
  const ChoiceColors({
    required this.fill,
    required this.border,
    required this.text,
  });

  final Color fill;
  final Color border;
  final Color text;

  static ChoiceColors lerp(ChoiceColors a, ChoiceColors b, double t) =>
      ChoiceColors(
        fill: Color.lerp(a.fill, b.fill, t)!,
        border: Color.lerp(a.border, b.border, t)!,
        text: Color.lerp(a.text, b.text, t)!,
      );
}

/// The colors of the exercises answered by picking an option.
@immutable
class NavikaAnswerColors extends ThemeExtension<NavikaAnswerColors> {
  const NavikaAnswerColors({
    required this.idle,
    required this.correct,
    required this.wrong,
    required this.dimmed,
    required this.picked,
    required this.correctBadge,
    required this.wrongBadge,
    required this.onBadge,
    required this.note,
    required this.onNote,
    required this.gap,
    required this.answerBox,
    required this.heroWritten,
    required this.heroNext,
    required this.onHeroNext,
    required this.prepositions,
    required this.cyrillic,
  });

  final ChoiceColors idle;
  final ChoiceColors correct;
  final ChoiceColors wrong;

  /// The options that no longer matter.
  final ChoiceColors dimmed;

  /// A picked ending, in the gap of its sentence.
  final ChoiceColors picked;

  final Color correctBadge;
  final Color wrongBadge;
  final Color onBadge;

  /// The note that explains an answer.
  final Color note;
  final Color onNote;

  /// The line where the answer goes.
  final Color gap;

  /// The box with the Cyrillic written so far.
  final Color answerBox;

  /// Letters on the hero card that are written already, and the next one.
  final Color heroWritten;
  final Color heroNext;
  final Color onHeroNext;

  final DrillThreads prepositions;
  final DrillThreads cyrillic;

  static NavikaAnswerColors of(BuildContext context) =>
      Theme.of(context).extension<NavikaAnswerColors>()!;

  /// Only the two themes below exist, so nothing copies single colors.
  @override
  NavikaAnswerColors copyWith() => this;

  @override
  NavikaAnswerColors lerp(covariant NavikaAnswerColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return NavikaAnswerColors(
      idle: ChoiceColors.lerp(idle, other.idle, t),
      correct: ChoiceColors.lerp(correct, other.correct, t),
      wrong: ChoiceColors.lerp(wrong, other.wrong, t),
      dimmed: ChoiceColors.lerp(dimmed, other.dimmed, t),
      picked: ChoiceColors.lerp(picked, other.picked, t),
      correctBadge: mix(correctBadge, other.correctBadge),
      wrongBadge: mix(wrongBadge, other.wrongBadge),
      onBadge: mix(onBadge, other.onBadge),
      note: mix(note, other.note),
      onNote: mix(onNote, other.onNote),
      gap: mix(gap, other.gap),
      answerBox: mix(answerBox, other.answerBox),
      heroWritten: mix(heroWritten, other.heroWritten),
      heroNext: mix(heroNext, other.heroNext),
      onHeroNext: mix(onHeroNext, other.onHeroNext),
      prepositions: DrillThreads.lerp(prepositions, other.prepositions, t),
      cyrillic: DrillThreads.lerp(cyrillic, other.cyrillic, t),
    );
  }
}

// Same role hierarchy as nalelu's nal_themes.dart and handrills'
// hd_themes.dart. navika's thread colors come from its cross-stitch art: a
// deep teal primary, a navy hero and one color pair per case.
const _ink = Color(0xFF0B2531);
const _teal = Color(0xFF0F6282);
const _deepTeal = Color(0xFF0B4A63);
const _paleTeal = Color(0xFFCFE5EE);
const _sky = Color(0xFF8CCBDD);
const _mist = Color(0xFFEEF5F8);
const _mistContainer = Color(0xFFE3EEF3);
const _mistContainerHigh = Color(0xFFD3E6EE);
const _mistContainerHighest = Color(0xFFC6DCE6);
const _mutedText = Color(0xFF4A6470);
const _softBorder = Color(0xFFCFE1E8);
const _strongBorder = Color(0xFF9FBFCC);
const _heroLedge = Color(0xFF0F4A60);
const _amber = Color(0xFFD99A00);
const _paleAmber = Color(0xFFFFF1C9);
const _brown = Color(0xFF6B4A00);
const _success = Color(0xFF17804D);
const _successLight = Color(0xFFDDF2E5);
const _successDark = Color(0xFF0F5F38);
const _masculine = Color(0xFF6C5CE7);
const _feminine = Color(0xFFD6308A);
const _neuter = Color(0xFF46A10D);
const _equalItem = Color(0xFFFFC107);
const _numbers = Color(0xFFFFE3A6);
const _onNumbers = Color(0xFF6B4400);
const _numbersLedge = Color(0xFFE3B04B);
const _marigold = Color(0xFFF5B83D);
const _darkMarigold = Color(0xFFB87300);
const _verbsStitch = Color(0xFF2F8FAE);

// Dark theme: near-black neutral surfaces, a sky blue primary with dark text
// and a deep teal hero card.
const _darkPage = Color(0xFF111518);
const _darkContainerLowest = Color(0xFF0B0E10);
const _darkContainerLow = Color(0xFF1C2126);
const _darkContainer = Color(0xFF20262B);
const _darkContainerHigh = Color(0xFF232A30);
const _darkContainerHighest = Color(0xFF2B333A);
const _darkPrimary = Color(0xFF6CC3DE);
const _darkText = Color(0xFFEEF3F5);
const _darkOnContainer = Color(0xFFE3EEF2);
const _darkMutedText = Color(0xFFA9B8BF);
const _darkOutline = Color(0xFF4E5B63);
const _darkOutlineVariant = Color(0xFF2E373D);
const _darkHero = Color(0xFF10303F);
const _darkHeroLedge = Color(0xFF05090C);
const _darkAmber = Color(0xFFF5C842);
const _darkOnAmber = Color(0xFF2A1F00);
const _darkAmberContainer = Color(0xFF3A3010);
const _darkOnAmberContainer = Color(0xFFFBE6A8);
const _darkSuccess = Color(0xFF55B07A);
const _darkOnSuccess = Color(0xFF0B1F12);
const _darkSuccessContainer = Color(0xFF17291E);
const _darkOnSuccessContainer = Color(0xFFA2E1B9);
const _darkMasculine = Color(0xFFA79BFF);
const _darkFeminine = Color(0xFFF07AB8);
const _darkNeuter = Color(0xFF7BC94A);
const _darkEqualItem = Color(0xFFFFD54F);
const _darkNumbers = Color(0xFF3A2E12);
const _darkOnNumbers = Color(0xFFFFD98A);
const _darkNumbersLedge = Color(0xFF1E1707);

// Case colors, from the case motif art.
const _lightCases = {
  Cases.Nom: CaseColors(container: Color(0xFFDCEEF4), accent: _teal),
  Cases.Gen:
      CaseColors(container: Color(0xFFFADFEA), accent: Color(0xFFB8336A)),
  Cases.Dat:
      CaseColors(container: Color(0xFFFFEBC2), accent: Color(0xFFA06A00)),
  Cases.Aku:
      CaseColors(container: Color(0xFFE9E2F8), accent: Color(0xFF6A4BB0)),
  Cases.Vok:
      CaseColors(container: Color(0xFFFCE3DA), accent: Color(0xFFC4512D)),
  Cases.Lok:
      CaseColors(container: Color(0xFFE9F0D3), accent: Color(0xFF5E7A1F)),
  Cases.Ins:
      CaseColors(container: Color(0xFFDFE5F6), accent: Color(0xFF3A4F8F)),
  Cases.All: CaseColors(container: _ink, accent: _sky),
};

const _darkCases = {
  Cases.Nom: CaseColors(container: Color(0xFF15303A), accent: _sky),
  Cases.Gen:
      CaseColors(container: Color(0xFF3A1A27), accent: Color(0xFFF07BA8)),
  Cases.Dat:
      CaseColors(container: Color(0xFF3A2E12), accent: Color(0xFFF5C842)),
  Cases.Aku:
      CaseColors(container: Color(0xFF2A2340), accent: Color(0xFFB9A2F0)),
  Cases.Vok:
      CaseColors(container: Color(0xFF3A2119), accent: Color(0xFFEE9A7C)),
  Cases.Lok:
      CaseColors(container: Color(0xFF2A3216), accent: Color(0xFFB5CF6E)),
  Cases.Ins:
      CaseColors(container: Color(0xFF1F2740), accent: Color(0xFF9DB0EC)),
  Cases.All: CaseColors(container: _darkHero, accent: _sky),
};

const _lightAnswers = NavikaAnswerColors(
  idle: ChoiceColors(
    fill: Colors.white,
    border: Color(0xFFB9D5DF),
    text: _ink,
  ),
  correct: ChoiceColors(
    fill: Color(0xFFEAF8F1),
    border: Color(0xFF2FA66A),
    text: Color(0xFF0F6B40),
  ),
  wrong: ChoiceColors(
    fill: Color(0xFFFDE8E1),
    border: Color(0xFFD0502E),
    text: Color(0xFF9E3517),
  ),
  dimmed: ChoiceColors(
    fill: Colors.white,
    border: Color(0xFFDCE8EC),
    text: Color(0xFF8FA3AC),
  ),
  picked: ChoiceColors(
    fill: Color(0xFFFFF3CC),
    border: Color(0xFFE8A800),
    text: Color(0xFF5C4300),
  ),
  correctBadge: Color(0xFF14804D),
  wrongBadge: Color(0xFFD0502E),
  onBadge: Colors.white,
  note: Color(0xFFFFF3CC),
  onNote: Color(0xFF5C4300),
  gap: Color(0xFFE8A800),
  answerBox: Color(0xFFF6FAFB),
  heroWritten: Color(0xFF7E97A3),
  heroNext: _marigold,
  onHeroNext: _ink,
  prepositions: DrillThreads(
    stitch: Color(0xFF55AECB),
    mastery: _darkPrimary,
    progress: Color(0xFF1F7A99),
  ),
  cyrillic: DrillThreads(
    stitch: Color(0xFFD4487F),
    mastery: Color(0xFFF07BA8),
    progress: Color(0xFFB8336A),
  ),
);

const _darkAnswers = NavikaAnswerColors(
  idle: ChoiceColors(
    fill: _darkContainerHigh,
    border: _darkOutline,
    text: _darkText,
  ),
  correct: ChoiceColors(
    fill: _darkSuccessContainer,
    border: _darkSuccess,
    text: _darkOnSuccessContainer,
  ),
  wrong: ChoiceColors(
    fill: Color(0xFF3A2119),
    border: Color(0xFFD9694A),
    text: Color(0xFFF2AE96),
  ),
  dimmed: ChoiceColors(
    fill: _darkContainerLow,
    border: _darkOutlineVariant,
    text: Color(0xFF7D8B92),
  ),
  picked: ChoiceColors(
    fill: _darkAmberContainer,
    border: _darkAmber,
    text: _darkOnAmberContainer,
  ),
  correctBadge: Color(0xFF14804D),
  wrongBadge: Color(0xFFD0502E),
  onBadge: Colors.white,
  note: _darkAmberContainer,
  onNote: _darkOnAmberContainer,
  gap: _darkAmber,
  answerBox: _darkContainerHigh,
  heroWritten: Color(0xFF7E97A3),
  heroNext: _marigold,
  onHeroNext: _ink,
  prepositions: DrillThreads(
    stitch: Color(0xFF55AECB),
    mastery: _darkPrimary,
    progress: _darkPrimary,
  ),
  cyrillic: DrillThreads(
    stitch: Color(0xFFD4487F),
    mastery: Color(0xFFF07BA8),
    progress: Color(0xFFF07BA8),
  ),
);

final navikaLightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: _mist,
  colorScheme: ColorScheme.light(
    primary: _teal,
    onPrimary: Colors.white,
    primaryContainer: _paleTeal,
    onPrimaryContainer: _deepTeal,
    // Secondary is the hinted-answer family.
    secondary: _amber,
    onSecondary: Colors.white,
    secondaryContainer: _paleAmber,
    onSecondaryContainer: _brown,
    tertiary: _success,
    onTertiary: Colors.white,
    tertiaryContainer: _successLight,
    onTertiaryContainer: _successDark,
    surface: _mist,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: _mistContainer,
    surfaceContainerHigh: _mistContainerHigh,
    surfaceContainerHighest: _mistContainerHighest,
    onSurface: _ink,
    onSurfaceVariant: _mutedText,
    outline: _strongBorder,
    outlineVariant: _softBorder,
    // The dark "hero" cards, in both themes.
    inverseSurface: _ink,
    onInverseSurface: Colors.white,
    inversePrimary: _sky,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeLight,
  extensions: const [
    _lightAnswers,
    NavikaThemeColors(
      masculine: _masculine,
      feminine: _feminine,
      neuter: _neuter,
      equalItem: _equalItem,
      hintedCorrect: _amber,
      onHintedCorrect: Colors.white,
      heroLedge: _heroLedge,
      numbersContainer: _numbers,
      onNumbersContainer: _onNumbers,
      numbersLedge: _numbersLedge,
      numbersAccent: _marigold,
      numbersProgress: _darkMarigold,
      tensTile: _teal,
      verbsStitch: _verbsStitch,
      cases: _lightCases,
    ),
  ],
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected) ? _teal : _softBorder,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: _teal,
    linearTrackColor: _mistContainerHigh,
  ),
);

final navikaDarkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: _darkPage,
  colorScheme: ColorScheme.dark(
    primary: _darkPrimary,
    onPrimary: _ink,
    primaryContainer: _darkContainerHigh,
    onPrimaryContainer: _darkOnContainer,
    secondary: _darkAmber,
    onSecondary: _darkOnAmber,
    secondaryContainer: _darkAmberContainer,
    onSecondaryContainer: _darkOnAmberContainer,
    tertiary: _darkSuccess,
    onTertiary: _darkOnSuccess,
    tertiaryContainer: _darkSuccessContainer,
    onTertiaryContainer: _darkOnSuccessContainer,
    surface: _darkPage,
    surfaceContainerLowest: _darkContainerLowest,
    surfaceContainerLow: _darkContainerLow,
    surfaceContainer: _darkContainer,
    surfaceContainerHigh: _darkContainerHigh,
    surfaceContainerHighest: _darkContainerHighest,
    onSurface: _darkText,
    onSurfaceVariant: _darkMutedText,
    outline: _darkOutline,
    outlineVariant: _darkOutlineVariant,
    // The hero cards.
    inverseSurface: _darkHero,
    onInverseSurface: Colors.white,
    inversePrimary: _sky,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeDark,
  extensions: const [
    _darkAnswers,
    NavikaThemeColors(
      masculine: _darkMasculine,
      feminine: _darkFeminine,
      neuter: _darkNeuter,
      equalItem: _darkEqualItem,
      hintedCorrect: _darkAmber,
      onHintedCorrect: _darkOnAmber,
      heroLedge: _darkHeroLedge,
      numbersContainer: _darkNumbers,
      onNumbersContainer: _darkOnNumbers,
      numbersLedge: _darkNumbersLedge,
      numbersAccent: _marigold,
      numbersProgress: _marigold,
      tensTile: _teal,
      verbsStitch: _verbsStitch,
      cases: _darkCases,
    ),
  ],
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? _darkPrimary
          : _darkContainerHighest,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: _darkPrimary,
    linearTrackColor: _darkContainerHighest,
  ),
);
