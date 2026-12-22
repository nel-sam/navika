import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:navika/widgets/shared/nav_coach_tip_sheet.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_chart.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_header_toggle.dart';
import 'package:navika/widgets/shared/exercise_scaffold.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_exercise_reward_sheet.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_session_progress.dart';
import 'package:navika/widgets/shared/nav_universal_text_input_wrapper.dart';
import 'package:navika/widgets/shared/stitch_border.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_mastery_dashes.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

/// One sentence of the Cyrillic drill and how the attempt went.
class CyrillicDrillItem {
  CyrillicDrillItem(this.sentence, this.dialect);

  static const answerKey = 'answer';

  final CyrillicBankItem sentence;
  final DialectType dialect;
  final NAnswerAttempt attempt = NAnswerAttempt();
  String input = '';

  /// The sentence in the Latin spelling of [dialect].
  String get latin => sentence.latinFor(dialect);

  String get cyrillic => toCyrillic(latin);

  String get studyKey => 'cyrillic:$latin';

  List<String> get correctValues => [cyrillic];

  bool get isSolved =>
      universalTextInputStatus(value: input, correctValues: correctValues) ==
      NUniversalTextInputStatus.correct;

  NAnswerField get answerField =>
      (key: answerKey, value: input, correctValues: correctValues);

  /// How many letters of the Latin sentence the typed Cyrillic already
  /// covers, counting a digraph such as lj as the one letter it becomes.
  int get coveredLatinLength {
    final typed = input.toLowerCase();
    if (typed.isEmpty) return 0;
    var covered = 0;
    // No early exit: the first letter of a digraph alone converts to a
    // different letter than the pair does.
    for (var length = 1; length <= latin.length; length++) {
      final converted = toCyrillic(latin.substring(0, length)).toLowerCase();
      if (typed.startsWith(converted)) covered = length;
    }
    return covered;
  }
}

/// A session of sentences to write in Cyrillic, one at a time.
class CyrillicDrill extends StatefulWidget {
  const CyrillicDrill({super.key});

  @override
  State<CyrillicDrill> createState() => _CyrillicDrillState();
}

typedef _Loaded = ({
  StudyStore store,
  DialectType dialect,
  ExerciseDisplaySettings display,
});

class _CyrillicDrillState extends State<CyrillicDrill> {
  late Future<_Loaded> _loading = _load();

  Future<_Loaded> _load() async {
    final store = await StudyStore.load();
    final settings = await SettingsNotifier().getAllSettings();
    final display = await ExerciseDisplaySettings.load();
    return (store: store, dialect: settings.dialectType, display: display);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_Loaded>(
      future: _loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(N.t('progressLoadError'),
                          textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => setState(() => _loading = _load()),
                        child: Text(N.t('retry')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        final loaded = snapshot.data;
        if (loaded == null) {
          return const Scaffold(body: Center(child: NSpinner()));
        }
        return _CyrillicDrillSession(
          store: loaded.store,
          dialect: loaded.dialect,
          initialDisplay: loaded.display,
        );
      },
    );
  }
}

class _CyrillicDrillSession extends StatefulWidget {
  const _CyrillicDrillSession({
    required this.store,
    required this.dialect,
    required this.initialDisplay,
  });

  final StudyStore store;
  final DialectType dialect;
  final ExerciseDisplaySettings initialDisplay;

  @override
  State<_CyrillicDrillSession> createState() => _CyrillicDrillSessionState();
}

class _CyrillicDrillSessionState extends State<_CyrillicDrillSession> {
  static const _mastery = StudyStore.masteryThreshold;

  late final List<CyrillicDrillItem> _items = widget.store.session(
    [
      for (final sentence in cyrillicWordBank)
        CyrillicDrillItem(sentence, widget.dialect),
    ],
    (item) => item.studyKey,
  );
  late ExerciseDisplaySettings _display = widget.initialDisplay;
  int _index = 0;
  bool _completionWritePending = false;

  // One key per sentence: sharing one would carry the input's state over.
  final Map<int, GlobalKey<NUniversalTextInputState>> _inputKeys = {};

  CyrillicDrillItem get _item => _items[_index];
  bool get _isLast => _index == _items.length - 1;

  GlobalKey<NUniversalTextInputState> get _inputKey =>
      _inputKeys.putIfAbsent(_index, GlobalKey.new);

  Color get _accent {
    final colorScheme = Theme.of(context).colorScheme;
    return colorScheme.brightness == Brightness.dark
        ? colorScheme.primary
        : colorScheme.inversePrimary;
  }

  @override
  void initState() {
    super.initState();
    if (_items.isNotEmpty) unawaited(_markSeen());
  }

  Future<void> _markSeen() async {
    try {
      await widget.store.markSeen(_item.studyKey);
    } on Exception {
      if (mounted) _showMessage(N.t('progressSaveError'));
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _setDisplay(ExerciseDisplaySettings display) async {
    setState(() => _display = display);
    try {
      if (!await display.save() && mounted) {
        _showMessage(N.t('settingsSaveError'));
      }
    } on Exception {
      if (mounted) _showMessage(N.t('settingsSaveError'));
    }
  }

  void _goTo(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _index = index;
      _completionWritePending = false;
    });
    unawaited(_markSeen());
  }

  void _next() {
    setState(() => _item.attempt.leaveQuestion([_item.answerField]));
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      _goTo(_index + 1);
    }
  }

  void _onChanged(String value) {
    if (_item.attempt.completionHandled) return;
    setState(() => _item.input = value);
    if (_item.isSolved) {
      FocusManager.instance.primaryFocus?.unfocus();
      _tryRecordCompletion();
    }
  }

  void _tryRecordCompletion() {
    if (_item.attempt.completionHandled || _completionWritePending) return;
    _completionWritePending = true;
    unawaited(_recordCompletion(_item));
  }

  Future<void> _recordCompletion(CyrillicDrillItem item) async {
    final attempt = item.attempt;
    final before = widget.store.completedPracticeCount(item.studyKey);
    late int count;
    try {
      count = attempt.countsTowardMastery && before < _mastery
          ? await widget.store.recordCompletedPractice(item.studyKey)
          : before;
    } on Exception {
      _completionWritePending = false;
      if (mounted) _showMessage(N.t('progressSaveError'));
      return;
    }
    if (!mounted || item != _item) return;
    setState(() {
      attempt.completionHandled = true;
      _completionWritePending = false;
    });

    final message = switch (attempt.outcome) {
      NAttemptOutcome.hinted => N.t(
          'hintUsedMastery',
          inserts: ['$count', '$_mastery'],
        ),
      NAttemptOutcome.corrected => N.t(
          'correctedMastery',
          inserts: ['$count', '$_mastery'],
        ),
      NAttemptOutcome.perfect => count >= _mastery
          ? N.t('masteredMessage')
          : N.t('masteryUp', inserts: ['$count', '$_mastery']),
    };

    final shouldContinue = await showNavExerciseRewardSheet(
      dialect: widget.dialect,
      context: context,
      message: message,
      actionLabel: N.t(_isLast ? 'finishSession' : 'next'),
      usedHint: attempt.usedHint,
      answers: [
        NRewardAnswer(
          label: item.latin,
          answer: item.cyrillic,
        ),
      ],
    );
    if (shouldContinue == true && mounted) _next();
  }

  void _showCoachTip() {
    final item = _item;
    showNavCoachTipSheet(
      context: context,
      title: N.t('cyrillic'),
      description: N.t('cyrillicDesc'),
      examplesTitle: N.t('cyrillicDigraphs'),
      examples: [
        for (final pair in const ['Lj', 'Nj', 'Dž'])
          NCoachTipExample(number: pair, reading: toCyrillic(pair)),
      ],
      linkText: N.t('cyrillicChart'),
      linkDestination: (_) => CyrillicChart(
        latinString: item.latin,
        cyrillicString: item.cyrillic,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      header: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
            child: NavPageHeader(
              title: N.t('cyrillic'),
              trailing: [
                ExerciseHeaderInfoButton(
                  tooltip: N.t('coachTip'),
                  onPressed: _showCoachTip,
                ),
                ExerciseHeaderToggle(
                  label: 'EN',
                  tooltip: N.t('translation'),
                  isSelected: _display.showTranslations,
                  onPressed: () => _setDisplay(
                    _display.copyWith(
                      showTranslations: !_display.showTranslations,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 14),
            child: NavSessionProgress(
              currentIndex: _index,
              total: _items.length,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      bodyBuilder: (context, typing) => Column(
        children: [
          _buildHero(typing),
          SizedBox(height: typing ? 10 : 18),
          _buildAnswer(),
        ],
      ),
      chartButton: NavChartButton(
        text: N.t('cyrillicChart'),
        chart: (_) => CyrillicChart(
          latinString: _item.latin,
          cyrillicString: _item.cyrillic,
        ),
      ),
      actions: ExerciseActions(
        // Going back is free; only Next counts as leaving.
        onPrevious: _index == 0 ? null : () => _goTo(_index - 1),
        onHint: _item.attempt.completionHandled || _item.isSolved
            ? null
            : () => _inputKey.currentState?.giveHint(),
        onNext: _next,
        nextLabel: N.t(_isLast ? 'finishSession' : 'next'),
      ),
    );
  }

  /// The Latin sentence, with the part already written in Cyrillic in the
  /// accent color. Only the sentence is left while [typing], to fit above the
  /// keyboard.
  Widget _buildHero(bool typing) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onInverseSurface;
    final latin = _item.latin;
    final covered = _item.coveredLatinLength;
    final translation = _item.sentence.translation;

    return NavHeroCard(
      child: Column(
        children: [
          if (!typing) StitchBorder(color: _accent),
          Padding(
            padding: typing
                ? const EdgeInsets.fromLTRB(16, 10, 16, 10)
                : const EdgeInsets.fromLTRB(20, 14, 20, 14),
            child: Column(
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: latin.substring(0, covered),
                        style: TextStyle(color: _accent),
                      ),
                      TextSpan(text: latin.substring(covered)),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: typing ? 22 : 30,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                    color: textColor,
                  ),
                ),
                if (_display.showTranslations && translation.isNotEmpty) ...[
                  SizedBox(height: typing ? 4 : 8),
                  Text(
                    translation,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: typing ? 15 : 17,
                      fontWeight: FontWeight.w700,
                      color: _accent,
                    ),
                  ),
                ],
                if (!typing) const SizedBox(height: 12),
                if (!typing)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        N.t('mastery'),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: textColor.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(width: 10),
                      NMasteryDashes(
                        completedCount: widget.store
                            .completedPracticeCount(_item.studyKey)
                            .clamp(0, _mastery),
                        total: _mastery,
                        segmentWidth: 18,
                        segmentHeight: 8,
                        spacing: 4,
                        filledColor: _accent,
                        emptyColor: textColor.withValues(alpha: 0.25),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (!typing) StitchBorder(color: _accent, pointsDown: false),
        ],
      ),
    );
  }

  Widget _buildAnswer() {
    final colorScheme = Theme.of(context).colorScheme;
    final item = _item;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            N.t('writeInCyrillic'),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: colorScheme.onSurface,
            ),
          ),
        ),
        NavUniversalTextInputWrapper(
          key: ValueKey(item.studyKey),
          attempt: item.attempt,
          inputKey: _inputKey,
          fieldKey: CyrillicDrillItem.answerKey,
          value: item.input,
          correctValues: item.correctValues,
          onChanged: _onChanged,
          // Whole sentences have too many letters for a dot each.
          showProgressDots: false,
          beckon: true,
        ),
      ],
    );
  }
}
