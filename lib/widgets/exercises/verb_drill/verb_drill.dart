import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:navika/widgets/shared/nav_coach_tip_sheet.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/verb_drill/aspect_sheet.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_answer_cell.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_chart.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_header_toggle.dart';
import 'package:navika/widgets/shared/exercise_scaffold.dart';
import 'package:navika/widgets/shared/nav_universal_text_input_wrapper.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_exercise_reward_sheet.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/stitch_border.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_mastery_dashes.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

/// A session of verbs to conjugate in [tense], one verb at a time.
class VerbDrill extends StatefulWidget {
  const VerbDrill({super.key, required this.tense, this.store});

  /// [VerbTenses.Present] or [VerbTenses.PastPerfect].
  final VerbTenses tense;

  /// The menu's store, so its mastery counts update; loaded when null.
  final StudyStore? store;

  @override
  State<VerbDrill> createState() => _VerbDrillState();
}

typedef _Loaded = ({
  StudyStore store,
  Settings settings,
  ExerciseDisplaySettings display,
});

class _VerbDrillState extends State<VerbDrill> {
  late Future<_Loaded> _loading = _load();

  Future<_Loaded> _load() async {
    final store = widget.store ?? await StudyStore.load();
    final settings = await SettingsNotifier().getAllSettings();
    final display = await ExerciseDisplaySettings.load();
    return (store: store, settings: settings, display: display);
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
        return _VerbDrillSession(
          tense: widget.tense,
          store: loaded.store,
          settings: loaded.settings,
          initialDisplay: loaded.display,
        );
      },
    );
  }
}

class _VerbDrillSession extends StatefulWidget {
  const _VerbDrillSession({
    required this.tense,
    required this.store,
    required this.settings,
    required this.initialDisplay,
  });

  final VerbTenses tense;
  final StudyStore store;
  final Settings settings;
  final ExerciseDisplaySettings initialDisplay;

  @override
  State<_VerbDrillSession> createState() => _VerbDrillSessionState();
}

class _VerbDrillSessionState extends State<_VerbDrillSession> {
  static const _mastery = StudyStore.masteryThreshold;

  late final List<VerbDrillItem> _items;
  late ExerciseDisplaySettings _display = widget.initialDisplay;
  int _index = 0;
  bool _autofocus = false;
  bool _completionWritePending = false;

  // One key per form: sharing one would carry the input's focus and state
  // over to the next form instead of replacing it.
  final Map<String, GlobalKey<NUniversalTextInputState>> _inputKeys = {};

  String get _tenseKey =>
      widget.tense == VerbTenses.PastPerfect ? 'pastTense' : 'presentTense';

  VerbDrillItem get _item => _items[_index];
  bool get _isLast => _index == _items.length - 1;

  @override
  void initState() {
    super.initState();
    final pool = verbDrillPool(
      tense: widget.tense,
      dialect: widget.settings.dialectType,
    );
    _items = widget.store.session(pool, (item) => item.studyKey, size: 10);
    if (_items.isNotEmpty) unawaited(_markSeen());
  }

  GlobalKey<NUniversalTextInputState> _inputKey(String formKey) =>
      _inputKeys.putIfAbsent('$_index:$formKey', GlobalKey.new);

  String _script(String text) =>
      _display.showCyrillic ? toCyrillic(text) : text;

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
      _autofocus = false;
      _completionWritePending = false;
    });
    unawaited(_markSeen());
  }

  void _next() {
    setState(() => _item.attempt.leaveQuestion(_item.answerFields));
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      _goTo(_index + 1);
    }
  }

  void _selectForm(VerbDrillForm form) {
    final isSolved = _item.isSolved(form);
    setState(() {
      if (_item.activeFormKey != form.key) {
        // The active input is replaced rather than unfocused, so leaving it
        // is recorded here instead of relying on focus.
        _item.attempt.leaveField(_item.answerField(_item.activeForm));
      }
      _item.activeFormKey = form.key;
      _autofocus = !isSolved;
    });
    if (isSolved) FocusManager.instance.primaryFocus?.unfocus();
  }

  void _onChanged(VerbDrillForm form, String value) {
    if (_item.attempt.completionHandled) return;
    setState(() {
      _item.setInput(form.key, value);
      if (_item.isSolved(form)) {
        final next = _item.nextUnsolved(form.key);
        if (next != null) {
          _item.activeFormKey = next.key;
          // A hint can finish a form with the keyboard closed; keep it so.
          _autofocus = _inputKey(form.key).currentState?.hasFocus ?? false;
        } else {
          _autofocus = false;
        }
      }
    });
    if (_item.isComplete) {
      FocusManager.instance.primaryFocus?.unfocus();
      _tryRecordCompletion();
    }
  }

  void _tryRecordCompletion() {
    if (!_item.isComplete ||
        _item.attempt.completionHandled ||
        _completionWritePending) {
      return;
    }
    _completionWritePending = true;
    unawaited(_recordCompletion(_item));
  }

  Future<void> _recordCompletion(VerbDrillItem item) async {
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

    final masteryLine = switch (attempt.outcome) {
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
      dialect: widget.settings.dialectType,
      context: context,
      message: [
        N.t(
          'verbAllForms',
          inserts: ['${item.forms.length}', _script(item.verb.infinitive)],
        ),
        masteryLine,
      ].join('\n'),
      actionLabel: N.t(_isLast ? 'finishSession' : 'nextVerb'),
      usedHint: attempt.usedHint,
      answers: [
        for (final form in item.forms)
          NRewardAnswer(
            label: _script(form.pronoun),
            answer: _script(form.answer),
          ),
      ],
    );
    if (shouldContinue == true && mounted) _next();
  }

  @override
  Widget build(BuildContext context) {
    final title = N.t(_tenseKey);
    if (_items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
                child: NavPageHeader(title: title),
              ),
              Expanded(child: Center(child: Text(N.t('noExercises')))),
            ],
          ),
        ),
      );
    }

    return ExerciseScaffold(
      header: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 20, 12),
        child: NavPageHeader(title: title, trailing: _headerToggles()),
      ),
      bodyBuilder: (context, typing) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (typing) _buildCompactHero() else _buildHero(),
          SizedBox(height: typing ? 8 : 14),
          _buildActiveForm(),
          const SizedBox(height: 18),
          _buildGrid(),
        ],
      ),
      chartButton: NavChartButton(text: N.t('verbChart'), chart: _chart),
      actions: ExerciseActions(
        // Going back is free; only Next counts as leaving the verb.
        onPrevious: _index == 0 ? null : () => _goTo(_index - 1),
        onHint: _item.attempt.completionHandled ||
                _item.isSolved(_item.activeForm)
            ? null
            : () => _inputKey(_item.activeForm.key).currentState?.giveHint(),
        onNext: _next,
        nextLabel: N.t(_isLast ? 'finishSession' : 'nextVerb'),
      ),
    );
  }

  Widget _chart(BuildContext context) => VerbChart(
        verb: _item.verb,
        dialect: widget.settings.dialectType,
      );

  void _showCoachTip() {
    final isPast = widget.tense == VerbTenses.PastPerfect;
    showNavCoachTipSheet(
      context: context,
      title: N.t(_tenseKey),
      description: N.t(isPast ? 'pastTenseDesc' : 'presentTenseDesc'),
      linkText: N.t('verbChart'),
      linkDestination: _chart,
    );
  }

  List<Widget> _headerToggles() => [
        ExerciseHeaderInfoButton(
          tooltip: N.t('coachTip'),
          onPressed: _showCoachTip,
        ),
        ExerciseHeaderToggle(
          label: 'EN',
          tooltip: N.t('translation'),
          isSelected: _display.showTranslations,
          onPressed: () => _setDisplay(
            _display.copyWith(showTranslations: !_display.showTranslations),
          ),
        ),
        ExerciseHeaderToggle(
          label: 'Ћ',
          tooltip: N.t('cyrillicScript'),
          isSelected: _display.showCyrillic,
          onPressed: () => _setDisplay(
            _display.copyWith(showCyrillic: !_display.showCyrillic),
          ),
        ),
      ];

  String _aspectLabel(Verb verb) => switch (verb.verbPerfectiveType) {
        VerbPerfectiveTypes.Perfective => N.t('perfective'),
        VerbPerfectiveTypes.Imperfective => N.t('imperfective'),
        VerbPerfectiveTypes.Unspecified => '',
      };

  Widget _buildHero() {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onInverseSurface;
    final stitchColor = NavikaThemeColors.of(context).verbsStitch;

    return NavHeroCard(
      child: Column(
        children: [
          StitchBorder(color: stitchColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _script(_item.verb.infinitive),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 52,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.5,
                      color: textColor,
                    ),
                  ),
                ),
                if (_display.showTranslations)
                  Text(
                    _item.verb.getTranslation(context).toString().toLowerCase(),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.inversePrimary,
                    ),
                  ),
                const SizedBox(height: 8),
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
                      filledColor: stitchColor,
                      emptyColor: textColor.withValues(alpha: 0.25),
                    ),
                  ],
                ),
              ],
            ),
          ),
          StitchBorder(color: stitchColor, pointsDown: false),
        ],
      ),
    );
  }

  /// The verb and its meaning on one line, to fit above the keyboard.
  Widget _buildCompactHero() {
    final colorScheme = Theme.of(context).colorScheme;
    return NavHeroCard(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: SizedBox(
        width: double.infinity,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: _script(_item.verb.infinitive),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                    color: colorScheme.onInverseSurface,
                  ),
                ),
                if (_display.showTranslations)
                  TextSpan(
                    text: '  '
                        '${_item.verb.getTranslation(context).toString().toLowerCase()}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.inversePrimary,
                    ),
                  ),
              ],
            ),
            maxLines: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildActiveForm() {
    final colorScheme = Theme.of(context).colorScheme;
    final item = _item;
    final form = item.activeForm;
    final aspect = _aspectLabel(item.verb);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _script(form.pronoun),
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.4,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            if (aspect.isNotEmpty)
              FilledButton(
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  showAspectSheet(
                    context: context,
                    verb: _script(item.verb.infinitive),
                    aspect: item.verb.verbPerfectiveType,
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(aspect),
                    const SizedBox(width: 8),
                    const Icon(Icons.info_outline, size: 20),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        NavUniversalTextInputWrapper(
          key: ValueKey('${item.studyKey}:${form.key}'),
          attempt: item.attempt,
          inputKey: _inputKey(form.key),
          fieldKey: form.key,
          value: item.input(form.key),
          correctValues:
              item.correctValues(form, cyrillicFirst: _display.showCyrillic),
          onChanged: (value) => _onChanged(form, value),
          autofocus: _autofocus,
          beckon: true,
        ),
      ],
    );
  }

  Widget _buildGrid() {
    final colorScheme = Theme.of(context).colorScheme;
    final item = _item;
    final singular = item.forms.where((form) => !form.isPlural).toList();
    final plural = item.forms.where((form) => form.isPlural).toList();
    final rows = max(singular.length, plural.length);
    final headingStyle = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.2,
      color: colorScheme.primary,
    );

    Widget cell(VerbDrillForm? form) {
      if (form == null) return const SizedBox(height: 56);
      return VerbAnswerCell(
        pronoun: _script(form.pronoun),
        answer: _script(item.input(form.key)),
        isSolved: item.isSolved(form),
        isHinted: item.attempt.isHinted(form.key),
        isSelected: item.activeFormKey == form.key,
        onTap: () => _selectForm(form),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 48,
              child: Text(
                '${item.solvedCount} / ${item.forms.length}',
                style: headingStyle.copyWith(letterSpacing: 0),
              ),
            ),
            Expanded(
              child: Text(
                N.t('singular').toUpperCase(),
                textAlign: TextAlign.center,
                style: headingStyle,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                N.t('plural').toUpperCase(),
                textAlign: TextAlign.center,
                style: headingStyle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (var row = 0; row < rows; row++) ...[
          Row(
            children: [
              SizedBox(
                width: 48,
                child: Text(
                  _personLabel(singular, row),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                  child: cell(row < singular.length ? singular[row] : null)),
              const SizedBox(width: 10),
              Expanded(child: cell(row < plural.length ? plural[row] : null)),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  /// "1st", "2nd" or "3rd" on the first row of each person; empty after.
  String _personLabel(List<VerbDrillForm> forms, int row) {
    if (row >= forms.length) return '';
    final person = forms[row].person;
    if (row > 0 && forms[row - 1].person == person) return '';
    return N.t('person_$person');
  }
}
