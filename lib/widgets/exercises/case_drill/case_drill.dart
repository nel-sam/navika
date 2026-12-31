import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/nav_coach_tip_sheet.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/words/case_words.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/state/cases/answer_notes.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/study/study_tuning.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/ending_span.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';
import 'package:navika/widgets/exercises/case_drill/case_sentence.dart';
import 'package:navika/widgets/exercises/case_drill/choose_answer.dart';
import 'package:navika/widgets/exercises/case_drill/judge_answer.dart';
import 'package:navika/widgets/shared/answer_note.dart';
import 'package:navika/widgets/shared/display_settings_state.dart';
import 'package:navika/widgets/shared/drill_header.dart';
import 'package:navika/widgets/shared/drill_hero.dart';
import 'package:navika/widgets/shared/drill_loader.dart';
import 'package:navika/widgets/shared/exercise_card.dart';
import 'package:navika/widgets/exercises/case_drill/answer_page.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_scaffold.dart';
import 'package:navika/widgets/shared/nav_universal_text_input_wrapper.dart';
import 'package:navika/widgets/shared/study_result_recorder.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:navika/widgets/shared/nav_exercise_reward_sheet.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

/// A session of case sentences, one at a time: the declined form of the word
/// in each blank. The app picks how each one is answered; see [AnswerMethod].
class CaseDrill extends StatelessWidget {
  const CaseDrill({
    super.key,
    required this.caseType,
    required this.exerciseType,
    required this.title,
    this.store,
  })  : isCounting = false,
        words = null;

  /// Counting sentences: a number and the noun it counts, each declined.
  const CaseDrill.counting({super.key, required this.title, this.store})
      : caseType = Cases.Unspecified,
        exerciseType = ExerciseTypes.numbers_counting,
        isCounting = true,
        words = null;

  /// Sentences of every case that decline at least one of [words].
  const CaseDrill.words({
    super.key,
    required List<CaseWord> this.words,
    required this.title,
    this.store,
  })  : caseType = Cases.All,
        exerciseType = ExerciseTypes.unspecified,
        isCounting = false;

  final Cases caseType;
  final ExerciseTypes exerciseType;
  final String title;
  final bool isCounting;

  /// The words to practice; null for every sentence of the exercise.
  final List<CaseWord>? words;

  /// The menu's store, so its mastery counts update; loaded when null.
  final StudyStore? store;

  /// Replaces the answer methods to pick from, so a test knows what it gets.
  @visibleForTesting
  static Set<AnswerMethod>? debugMethods;

  @override
  Widget build(BuildContext context) => DrillLoader(
        store: store,
        builder: (data) => _CaseDrillSession(
          isCounting: isCounting,
          words: words,
          caseType: caseType,
          exerciseType: exerciseType,
          title: title,
          store: data.store,
          settings: data.settings,
          initialDisplay: data.display,
        ),
      );
}

class _CaseDrillSession extends StatefulWidget {
  const _CaseDrillSession({
    required this.isCounting,
    required this.words,
    required this.caseType,
    required this.exerciseType,
    required this.title,
    required this.store,
    required this.settings,
    required this.initialDisplay,
  });

  final bool isCounting;
  final List<CaseWord>? words;
  final Cases caseType;
  final ExerciseTypes exerciseType;
  final String title;
  final StudyStore store;
  final Settings settings;
  final ExerciseDisplaySettings initialDisplay;

  @override
  State<_CaseDrillSession> createState() => _CaseDrillSessionState();
}

class _CaseDrillSessionState extends State<_CaseDrillSession>
    with
        StudyResultRecorder<_CaseDrillSession>,
        DisplaySettingsState<_CaseDrillSession> {
  @override
  StudyStore get studyStore => widget.store;

  @override
  ExerciseDisplaySettings get initialDisplay => widget.initialDisplay;

  // Read once, so tuning that arrives mid-session waits for the next one.
  @override
  late final StudyMix studyMix = studyMixFor(
      widget.isCounting ? StudyExercise.counting : StudyExercise.cases);

  late final List<CaseDrillItem> _items;
  int _index = 0;
  bool _autofocus = false;
  bool _completionWritePending = false;

  // One key per blank of each item: sharing one would carry the input's
  // state over to the next blank instead of replacing it.
  final Map<String, GlobalKey<NUniversalTextInputState>> _inputKeys = {};

  CaseDrillItem get _item => _items[_index];
  bool get _isLast => _index == _items.length - 1;

  @override
  void initState() {
    super.initState();
    final dialect = widget.settings.dialectType;
    final isPremium = widget.settings.isPremium;
    final words = widget.words;
    final List<CaseDrillItem> pool;
    if (widget.isCounting) {
      pool = countingDrillPool(dialect: dialect)
          .map((combo) =>
              CaseDrillItem(combo, keyPrefix: CaseDrillItem.countingKeyPrefix))
          .toList();
    } else if (words != null) {
      // Shuffled, so a session of new sentences isn't all nominative.
      pool = sentencesWith(
        words,
        allWordsPool(dialect: dialect, isPremium: isPremium),
      ).map(CaseDrillItem.new).toList()
        ..shuffle();
    } else {
      pool = caseDrillPool(
        caseType: widget.caseType,
        exerciseType: widget.exerciseType,
        dialect: dialect,
        isPremium: isPremium,
      ).map(CaseDrillItem.new).toList();
    }
    // Hand-picked words: every sentence with them. A case or exercise type
    // only sets the pool.
    _items = widget.store.session(
      pool,
      (item) => item.studyKey,
      mix: studyMix,
      explicit: words != null,
    );
    final random = Random();
    final methods = CaseDrill.debugMethods ??
        (widget.isCounting
            ? const {AnswerMethod.type, AnswerMethod.chooseWord}
            : {...AnswerMethod.values});
    for (final item in _items) {
      final format = pickAnswerFormat(item, methods: methods, random: random);
      item.format = format;
      // The hero shows the word whose ending is chosen.
      if (format is ChooseFormat) item.activeBlank = format.endingBlank ?? 0;
    }
  }

  GlobalKey<NUniversalTextInputState> _inputKey(int blank) =>
      _inputKeys.putIfAbsent('$_index:$blank', GlobalKey.new);

  /// The case a blank asks for; mixed sentences name it on the blank.
  Cases _caseOf(CaseSentencePart part) {
    final caseType = _item.caseOf(part);
    return caseType == Cases.Unspecified ? widget.caseType : caseType;
  }

  Color get _accent => widget.isCounting
      ? NavikaThemeColors.of(context).numbersProgress
      : NavikaThemeColors.of(context)
          .caseColors(_caseOf(_item.activePart))
          .accent;

  /// [_accent] for the dark hero card.
  Color get _heroAccent =>
      widget.isCounting ? NavikaThemeColors.of(context).numbersAccent : _accent;

  String _script(String text) => display.showCyrillic ? toCyrillic(text) : text;
  Locale get _speech => display.showCyrillic ? cyrillicSpeech : latinSpeech;

  void _goTo(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _index = index;
      _autofocus = false;
      _completionWritePending = false;
    });
  }

  void _next() {
    final item = _item;
    setState(() => item.attempt.leaveQuestion(item.answerFields));
    // Moving on counts as a result; one being saved on completion is enough.
    if (!_completionWritePending) {
      unawaited(saveResult(item.studyKey, item.attempt, item.abilityResults));
    }
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      _goTo(_index + 1);
    }
  }

  void _onChanged(int blank, String value) {
    if (_item.attempt.completionHandled) return;
    setState(() {
      _item.setInput(blank, value);
      if (_item.isSolved(blank)) {
        final next = _item.nextUnsolved(blank);
        if (next != null) {
          _item.activeBlank = next;
          // A hint can finish a blank with the keyboard closed; keep it so.
          final hasFocus = _inputKey(blank).currentState?.hasFocus ?? false;
          if (widget.isCounting) {
            // Every blank has its own field on screen already.
            if (hasFocus) _inputKey(next).currentState?.requestFocus();
          } else {
            _autofocus = hasFocus;
          }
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

  /// Answers with [option]: the reward sheet when it is right, or else the
  /// right form and a note.
  void _pickOption(ChooseFormat format, ChoiceOption option) {
    if (format.isAnswered) return;
    final item = _item;
    setState(() {
      format.picked = option;
      if (option.isCorrect) {
        for (final (blank, form) in option.forms.indexed) {
          item.setInput(blank, form);
        }
      }
    });
    if (option.isCorrect) {
      _tryRecordCompletion();
    } else {
      _recordFeedback(item);
    }
  }

  void _judge(JudgeFormat format, bool saidCorrect) {
    if (format.isAnswered) return;
    final item = _item;
    setState(() {
      format.saidCorrect = saidCorrect;
      if (format.gotItRight) {
        for (var blank = 0; blank < item.blankIndexes.length; blank++) {
          item.setInput(blank, item.part(blank).correctValues.first);
        }
      }
    });
    _recordFeedback(item);
  }

  /// Saves the result of a question whose feedback is on the page itself.
  Future<void> _recordFeedback(CaseDrillItem item) async {
    // Counts as wrong unless every blank was filled in.
    item.attempt
      ..leaveQuestion(item.answerFields)
      ..completionHandled = true;
    await saveResult(item.studyKey, item.attempt, item.abilityResults);
    // The hero's mastery pills may have changed.
    if (mounted) setState(() {});
  }

  /// Fills in a letter, or takes away a wrong option. Null when there is
  /// nothing to help with.
  VoidCallback? _hint() {
    final item = _item;
    if (item.attempt.completionHandled) return null;
    switch (item.format) {
      case TypeFormat():
        return item.isSolved(item.activeBlank)
            ? null
            : () => _inputKey(item.activeBlank).currentState?.giveHint();
      case final ChooseFormat format:
        if (format.isAnswered || format.removable.isEmpty) return null;
        return () => setState(() {
              item.attempt.useHint(item.answerField(0).key);
              format.removed.add((format.removable..shuffle()).first);
            });
      case JudgeFormat():
        return null;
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

  Future<void> _recordCompletion(CaseDrillItem item) async {
    final attempt = item.attempt;
    final change =
        await saveResult(item.studyKey, attempt, item.abilityResults);
    if (change == null) {
      _completionWritePending = false;
      return;
    }
    if (!mounted || item != _item) return;
    setState(() {
      attempt.completionHandled = true;
      _completionWritePending = false;
    });

    final masteryText = masteryLine(attempt.outcome, change);
    final extraInfo = item.combo.extraInfo.trim();
    final blanks = [for (var b = 0; b < item.blankIndexes.length; b++) b];
    final parts = [for (final blank in blanks) item.part(blank)];
    final caseNames = {
      for (final part in parts)
        if (CaseInfo.all.any((info) => info.caseType == _caseOf(part)))
          CaseInfo.of(_caseOf(part)).name,
    };
    final message = [
      if (extraInfo.isNotEmpty) extraInfo,
      if (caseNames.isNotEmpty) caseNames.join(', '),
      masteryText,
    ].join('\n');

    final shouldContinue = await showNavExerciseRewardSheet(
      dialect: widget.settings.dialectType,
      context: context,
      message: message,
      actionLabel: N.t(_isLast ? 'finishSession' : 'next'),
      usedHint: attempt.usedHint,
      answers: [
        for (final blank in blanks)
          NRewardAnswer(
            label: _script(item.dictionary(blank)),
            answer: _script(item.part(blank).correctValues.first),
          ),
      ],
    );
    if (shouldContinue == true && mounted) _next();
  }

  @override
  Widget build(BuildContext context) {
    final dialect = widget.settings.dialectType;

    if (_items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
                child: NavPageHeader(title: widget.title),
              ),
              Expanded(child: Center(child: Text(N.t('noExercises')))),
            ],
          ),
        ),
      );
    }

    final format = _item.format;
    // The note under a wrong answer needs the room.
    final hidesChart =
        format is ChooseFormat && !(format.picked?.isCorrect ?? true);

    return ExerciseScaffold(
      header: DrillHeader(
        title: widget.title,
        onInfo: _showCoachTip,
        display: display,
        onDisplayChanged: setDisplay,
        currentIndex: _index,
        total: _items.length,
        progressColor: _accent,
      ),
      bodyBuilder: (context, typing) => Column(
        children: [
          if (typing) _buildCompactHero() else _buildHero(),
          SizedBox(height: typing ? 8 : 14),
          // Whether the forms are right depends on more than one word's tags.
          if (!typing && _item.format is! JudgeFormat) ...[
            _buildTags(),
            const SizedBox(height: 14),
          ],
          KeyedSubtree(
            key: const ValueKey('sentence'),
            child: _buildQuestion(typing),
          ),
          // It would give the options away; their note has it.
          if (widget.isCounting && _item.format is TypeFormat)
            _buildCountingRule(),
        ],
      ),
      chartButton: hidesChart
          ? null
          : ExerciseChartButton(
              tooltip: N.t(widget.isCounting ? 'numberGuide' : 'caseChart'),
              chart: (_) {
                if (widget.isCounting) {
                  return NumberGuide(
                    dialect: dialect,
                    initialTab: NumberGuideTab.counting,
                  );
                }
                final caseType = _caseOf(_item.activePart);
                return DeclensionGuide(
                  dialect: dialect,
                  startingCase:
                      CaseInfo.all.any((info) => info.caseType == caseType)
                          ? caseType
                          : Cases.Nom,
                );
              },
            ),
      actionsBuilder: (chart) => ExerciseActions(
        chart: chart,
        // Going back is free; only Next counts as leaving.
        onPrevious: _index == 0 ? null : () => _goTo(_index - 1),
        onHint: _hint(),
        showHint: format is! JudgeFormat,
        onNext: _next,
        nextLabel: N.t(_isLast ? 'finishSession' : 'next'),
      ),
    );
  }

  void _showCoachTip() {
    if (widget.isCounting) {
      showNavCoachTipSheet(
        context: context,
        title: widget.title,
        description: N.t('countingDesc'),
        examplesTitle: N.t('countingExamples'),
        examples: const [
          NCoachTipExample(number: '1', reading: 'grad'),
          NCoachTipExample(number: '2', reading: 'grada'),
          NCoachTipExample(number: '5', reading: 'gradova'),
        ],
      );
      return;
    }
    final caseType = widget.caseType;
    final isOneCase = CaseInfo.all.any((info) => info.caseType == caseType);
    showNavCoachTipSheet(
      context: context,
      title: widget.title,
      description:
          isOneCase ? CaseInfo.of(caseType).description : N.t('allCasesDesc'),
    );
  }

  Widget _buildHero() => DrillHero(
        stitchColor: _heroAccent,
        perfectCount: widget.store.completedPracticeCount(_item.studyKey),
        child: _item.format is JudgeFormat
            ? _buildHeroCase()
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: Text.rich(
                  widget.isCounting ? _countedThing() : _heroWord(),
                  maxLines: 1,
                ),
              ),
      );

  /// The case to check and its question, e.g. "Genitiv" and "koga? čega?".
  Widget _buildHeroCase() {
    final info = CaseInfo.of(_caseOf(_item.activePart));
    return Column(
      children: [
        Text(
          info.name,
          style: TextStyle(
            fontSize: 44,
            height: 1.1,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.4,
            color: Theme.of(context).colorScheme.onInverseSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _script(info.question(widget.settings.dialectType)),
          locale: _speech,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: NavikaThemeColors.of(context).heroCaseAccent(info.caseType),
          ),
        ),
      ],
    );
  }

  /// The word and its tags alone, to fit above the keyboard.
  Widget _buildCompactHero() {
    final textColor = Theme.of(context).colorScheme.onInverseSurface;
    return NavHeroCard(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text.rich(
                widget.isCounting
                    ? _countedThing(compact: true)
                    : _heroWord(compact: true),
                maxLines: 1,
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                _tags().join(' · '),
                maxLines: 1,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: textColor.withValues(alpha: 0.85),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The word to decline, and its ending once it is solved.
  TextSpan _heroWord({bool compact = false}) {
    final blank = _item.activeBlank;
    final isSolved = _item.isSolved(blank);
    final wordStyle = TextStyle(
      fontSize: compact ? 30 : 52,
      height: 1.1,
      fontWeight: FontWeight.w900,
      letterSpacing: compact ? -0.8 : -1.5,
      color: Theme.of(context).colorScheme.onInverseSurface,
    );
    final format = _item.format;
    if (format is ChooseFormat && format.stem == null) {
      // The options hold all the words, so none is the active one.
      return TextSpan(
        text: [
          for (var b = 0; b < _item.blankIndexes.length; b++)
            _script(_item.dictionary(b)),
        ].join(' · '),
        style: wordStyle,
      );
    }
    final dictionary = _script(_item.dictionary(blank));
    return isSolved
        ? endingSpan(
            stem: dictionary,
            form: _script(_item.input(blank)),
            style: wordStyle,
            endingColor: _heroAccent,
          )
        : TextSpan(text: dictionary, style: wordStyle);
  }

  /// What a counting sentence counts, e.g. "1 city", or "1 grad" without
  /// translations.
  TextSpan _countedThing({bool compact = false}) {
    final count = _item.count;
    final noun = _item.noun;
    final key = noun?.translationKey;
    final word = noun == null
        ? _script(_item.dictionary(_item.activeBlank))
        : key != null && display.showTranslations
            ? N.t(count == 1 ? key : '${key}_plural')
            : _script(noun.dictionary);
    return TextSpan(
      style: TextStyle(
        fontSize: compact ? 28 : 46,
        height: 1.1,
        fontWeight: FontWeight.w900,
        letterSpacing: compact ? -0.8 : -1.4,
        color: Theme.of(context).colorScheme.onInverseSurface,
      ),
      children: [
        if (count != null)
          TextSpan(
            text: '$count ',
            style: TextStyle(
              fontSize: compact ? 34 : 64,
              color: _heroAccent,
            ),
          ),
        TextSpan(text: word),
      ],
    );
  }

  /// Number, gender and animacy: what the ending depends on.
  List<String> _tags() {
    final combo = _item.combo;
    final numberTag = _item.numberTagKey;
    return [
      if (numberTag != null) N.t(numberTag),
      if (combo.gender == Genders.Masculine) N.t('masculine'),
      if (combo.gender == Genders.Feminine) N.t('feminine'),
      if (combo.gender == Genders.Neuter) N.t('neuter'),
      if (!widget.isCounting) N.t(combo.isAnimate ? 'animate' : 'inanimate'),
    ];
  }

  Widget _buildTags() {
    final colorScheme = Theme.of(context).colorScheme;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final tag in _tags())
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              tag,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildQuestion(bool typing) {
    final colorScheme = Theme.of(context).colorScheme;
    final item = _item;
    final format = item.format;

    return ExerciseCard(
      instruction: _instruction(),
      typing: typing,
      children: [
        CaseSentence(
          item: item,
          script: _script,
          speech: _speech,
          fontSize: typing ? 20 : 23,
          gapWidth: widget.isCounting ? 64 : 100,
        ),
        if (display.showTranslations && item.combo.translation.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            item.combo.translation,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: typing ? 15 : 16,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        SizedBox(height: typing ? 10 : 14),
        switch (format) {
          TypeFormat() =>
            widget.isCounting ? _buildCountingInputs() : _buildInput(),
          ChooseFormat() => ChooseAnswer(
              key: ValueKey(item.studyKey),
              format: format,
              script: _script,
              speech: _speech,
              onPicked: (option) => _pickOption(format, option),
            ),
          JudgeFormat() => JudgeAnswer(
              key: ValueKey(item.studyKey),
              format: format,
              onPicked: (saidCorrect) => _judge(format, saidCorrect),
            ),
        },
        if (_note() case final note?) ...[
          const SizedBox(height: 12),
          AnswerNote(text: note),
        ],
      ],
    );
  }

  /// What to do, or how it went.
  String _instruction() {
    switch (_item.format) {
      case TypeFormat():
        return N.t(widget.isCounting ? 'typeMethodWords' : 'pickMethodType');
      case final ChooseFormat format:
        if (format.isAnswered && !format.picked!.isCorrect) {
          return N.t('notQuiteForm');
        }
        return N.t(
          format.stem != null
              ? 'pickMethodEnding'
              : _item.blankIndexes.length > 1
                  ? 'pickMethodWords'
                  : 'pickMethodWord',
        );
      case final JudgeFormat format:
        if (!format.isAnswered) {
          return N.t(
            _item.blankIndexes.length > 1
                ? 'judgeQuestionMany'
                : 'judgeQuestionOne',
          );
        }
        final count = format.wrongForms.length;
        final prefix = format.gotItRight ? 'judgeRight' : 'judgeMissed';
        return switch (count) {
          0 => N.t('${prefix}None'),
          1 => N.t('${prefix}One'),
          _ => N.t('${prefix}Many', inserts: ['$count']),
        };
    }
  }

  String? _note() => switch (_item.format) {
        final ChooseFormat format
            when format.isAnswered && !format.picked!.isCorrect =>
          chooseNote(_item, format, script: _script),
        final JudgeFormat format when format.isAnswered =>
          judgeNote(_item, format, script: _script),
        _ => null,
      };

  Widget _buildInput() {
    final item = _item;
    final blank = item.activeBlank;
    return NavUniversalTextInputWrapper(
      key: ValueKey('${item.studyKey}:$blank'),
      attempt: item.attempt,
      inputKey: _inputKey(blank),
      fieldKey: item.answerField(blank).key,
      value: item.input(blank),
      correctValues:
          item.correctValues(blank, cyrillicFirst: display.showCyrillic),
      onChanged: (value) => _onChanged(blank, value),
      autofocus: _autofocus,
      beckon: true,
    );
  }

  /// A field for the number and one for the noun, side by side when both
  /// answers are short enough.
  Widget _buildCountingInputs() {
    final item = _item;
    final colorScheme = Theme.of(context).colorScheme;
    final blanks = [for (var b = 0; b < item.blankIndexes.length; b++) b];
    final longest = blanks
        .expand(item.correctValues)
        .fold<int>(0, (length, answer) => max(length, answer.length));
    final fields = [
      for (final blank in blanks)
        NavUniversalTextInputWrapper(
          key: ValueKey('${item.studyKey}:$blank'),
          attempt: item.attempt,
          inputKey: _inputKey(blank),
          fieldKey: item.answerField(blank).key,
          value: item.input(blank),
          correctValues:
              item.correctValues(blank, cyrillicFirst: display.showCyrillic),
          onChanged: (value) => _onChanged(blank, value),
          onFocused: () {
            if (!item.isSolved(blank)) {
              setState(() => item.activeBlank = blank);
            }
          },
          placeholder: N.t(
            item.part(blank).actualObject is Noun ? 'noun' : 'number',
          ),
          dotsBelow: true,
          borderColor: blank == item.activeBlank ? null : colorScheme.outline,
          beckon: blank == item.activeBlank,
          // The tip on where to type wraps badly under a half-width field.
          showTip: false,
          trailing: IconButton(
            onPressed: () => _openAnswer(blank),
            tooltip: N.t('showAnswer'),
            icon: const Icon(Icons.info_outline, size: 22),
            color: colorScheme.primary,
          ),
        ),
    ];

    if (longest > 10 || MediaQuery.textScalerOf(context).scale(10) > 13) {
      return Column(spacing: 10, children: fields);
    }
    return Row(
      spacing: 10,
      children: [for (final field in fields) Expanded(child: field)],
    );
  }

  /// Shows the answer with the declension of the word in [blank]. It gives
  /// the whole sentence away, so every open blank counts as hinted.
  void _openAnswer(int blank) {
    final item = _item;
    FocusManager.instance.primaryFocus?.unfocus();
    if (!item.attempt.completionHandled) {
      setState(() {
        for (var b = 0; b < item.blankIndexes.length; b++) {
          if (!item.isSolved(b)) item.attempt.useHint(item.answerField(b).key);
        }
      });
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AnswerPage(
          item: item,
          blank: blank,
          dialect: widget.settings.dialectType,
          display: display,
        ),
      ),
    );
  }

  /// The rule behind a counting sentence, under its card.
  Widget _buildCountingRule() {
    final extraInfo = _item.combo.extraInfo.trim();
    final rule = extraInfo.isNotEmpty ? extraInfo : N.t(_item.countingRuleKey);
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 14, 6, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, size: 22, color: _accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              rule,
              style: TextStyle(
                fontSize: 16,
                height: 1.35,
                fontWeight: FontWeight.w600,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
