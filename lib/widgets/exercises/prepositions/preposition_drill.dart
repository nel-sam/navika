import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/prepositions/preposition_drill_item.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/study/study_tuning.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_list.dart';
import 'package:navika/widgets/shared/answer_gap.dart';
import 'package:navika/widgets/shared/answer_note.dart';
import 'package:navika/widgets/shared/choice_grid.dart';
import 'package:navika/widgets/shared/choice_pill.dart';
import 'package:navika/widgets/shared/display_settings_state.dart';
import 'package:navika/widgets/shared/drill_header.dart';
import 'package:navika/widgets/shared/drill_hero.dart';
import 'package:navika/widgets/shared/drill_loader.dart';
import 'package:navika/widgets/shared/exercise_actions.dart';
import 'package:navika/widgets/shared/exercise_card.dart';
import 'package:navika/widgets/shared/exercise_scaffold.dart';
import 'package:navika/widgets/shared/exercise_chart_button.dart';
import 'package:navika/widgets/shared/nav_coach_tip_sheet.dart';
import 'package:navika/widgets/shared/nav_exercise_reward_sheet.dart';
import 'package:navika/widgets/shared/study_result_recorder.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';

/// A session of sentences with a gap for one of [level]'s prepositions.
class PrepositionDrill extends StatelessWidget {
  const PrepositionDrill({super.key, required this.level, this.store});

  final PrepositionLevel level;

  /// The menu's store, so its mastery counts update; loaded when null.
  final StudyStore? store;

  @override
  Widget build(BuildContext context) => DrillLoader(
        store: store,
        builder: (data) => _PrepositionDrillSession(
          level: level,
          store: data.store,
          dialect: data.settings.dialectType,
          initialDisplay: data.display,
        ),
      );
}

class _PrepositionDrillSession extends StatefulWidget {
  const _PrepositionDrillSession({
    required this.level,
    required this.store,
    required this.dialect,
    required this.initialDisplay,
  });

  final PrepositionLevel level;
  final StudyStore store;
  final DialectType dialect;
  final ExerciseDisplaySettings initialDisplay;

  @override
  State<_PrepositionDrillSession> createState() =>
      _PrepositionDrillSessionState();
}

class _PrepositionDrillSessionState extends State<_PrepositionDrillSession>
    with
        StudyResultRecorder<_PrepositionDrillSession>,
        DisplaySettingsState<_PrepositionDrillSession> {
  @override
  StudyStore get studyStore => widget.store;

  @override
  ExerciseDisplaySettings get initialDisplay => widget.initialDisplay;

  // Read once, so tuning that arrives mid-session waits for the next one.
  @override
  late final StudyMix studyMix = studyMixFor(StudyExercise.prepositions);

  late final List<PrepositionDrillItem> _items = widget.store.session(
    prepositionDrillPool(level: widget.level, dialect: widget.dialect),
    (item) => item.studyKey,
    mix: studyMix,
  );
  int _index = 0;

  PrepositionDrillItem get _item => _items[_index];
  bool get _isLast => _index == _items.length - 1;
  String get _caseName => CaseInfo.of(widget.level.caseType).name;

  String _script(String text) => display.showCyrillic ? toCyrillic(text) : text;
  Locale get _speech => display.showCyrillic ? cyrillicSpeech : latinSpeech;

  void _next() {
    final item = _item;
    setState(() => item.attempt.leaveQuestion([item.answerField]));
    // Does nothing if the answer was saved already.
    unawaited(saveResult(item.studyKey, item.attempt, item.abilityResults));
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _index++);
    }
  }

  Future<void> _pick(Preposition preposition) async {
    final item = _item;
    if (item.isAnswered) return;
    setState(() {
      item.picked = preposition;
      item.attempt.leaveQuestion([item.answerField]);
      item.attempt.completionHandled = true;
    });
    final change =
        await saveResult(item.studyKey, item.attempt, item.abilityResults);
    if (!mounted) return;
    // The hero's mastery pills may have changed.
    setState(() {});
    if (change == null || !item.isCorrect || item != _item) return;

    final shouldContinue = await showNavExerciseRewardSheet(
      context: context,
      dialect: widget.dialect,
      message: masteryLine(item.attempt.outcome, change),
      actionLabel: N.t(_isLast ? 'finishSession' : 'next'),
      usedHint: item.attempt.usedHint,
      answers: [
        NRewardAnswer(
          label: '${_script(item.answer)} + $_caseName',
          answer: _script(item.fullSentence),
        ),
      ],
    );
    if (shouldContinue == true && mounted) _next();
  }

  void _useHint() {
    final item = _item;
    setState(() {
      item.attempt.useHint(item.answerField.key);
      item.removed.add((item.removable..shuffle()).first);
    });
  }

  Widget _buildList(BuildContext context) => PrepositionList(
        dialect: widget.dialect,
        firstLevel: widget.level,
      );

  void _showCoachTip() {
    showNavCoachTipSheet(
      context: context,
      title: N.t('prepositions'),
      description: N.t('prepositionsDesc'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final threads = NavikaAnswerColors.of(context).prepositions;
    final isWrong = item.isAnswered && !item.isCorrect;
    final colorScheme = Theme.of(context).colorScheme;

    return ExerciseScaffold(
      header: DrillHeader(
        title: N.t('prepositions'),
        onInfo: _showCoachTip,
        display: display,
        onDisplayChanged: setDisplay,
        currentIndex: _index,
        total: _items.length,
        progressColor: threads.progress,
      ),
      bodyBuilder: (context, _) => Column(
        children: [
          DrillHero(
            stitchColor: threads.stitch,
            masteryColor: threads.mastery,
            perfectCount: widget.store.completedPracticeCount(item.studyKey),
            child: _buildHeroText(),
          ),
          const SizedBox(height: 14),
          ExerciseCard(
            instruction:
                N.t(isWrong ? 'notQuitePreposition' : 'pickPreposition'),
            children: [
              _buildSentence(),
              if (display.showTranslations) ...[
                const SizedBox(height: 4),
                Text(
                  item.translation,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 14),
              ChoiceGrid(
                columns: 2,
                children: [
                  for (final option in item.options) _buildOption(option),
                ],
              ),
              if (isWrong) ...[
                const SizedBox(height: 12),
                AnswerNote(text: _note()),
              ],
            ],
          ),
        ],
      ),
      chartButton: isWrong
          ? null
          : ExerciseChartButton(
              tooltip: N.t('prepositionList'), chart: _buildList),
      actionsBuilder: (chart) => ExerciseActions(
        chart: chart,
        // Going back is free; only Next counts as leaving.
        onPrevious: _index == 0 ? null : () => setState(() => _index--),
        onHint: item.isAnswered || item.removable.isEmpty ? null : _useHint,
        onNext: _next,
        nextLabel: N.t(_isLast ? 'finishSession' : 'next'),
      ),
    );
  }

  Widget _buildHeroText() {
    final colorScheme = Theme.of(context).colorScheme;
    final title = _script(widget.level.title(widget.dialect));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(
            title,
            locale: _speech,
            textAlign: TextAlign.center,
            style: TextStyle(
              // The dative ones are too long for one line of large text.
              fontSize: title.length <= 22 ? 40 : 26,
              height: 1.2,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              color: colorScheme.onInverseSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '+ $_caseName',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: colorScheme.inversePrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSentence() {
    final item = _item;
    final colors = NavikaAnswerColors.of(context);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: _script(item.before)),
          if (item.isAnswered)
            TextSpan(
              text: _script(item.answer),
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: colors.correct.text,
              ),
            )
          else
            answerGap(color: colors.gap, width: 56),
          TextSpan(text: _script(item.after)),
        ],
      ),
      key: const ValueKey('sentence'),
      locale: _speech,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 22,
        height: 1.4,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildOption(Preposition option) {
    final item = _item;
    final isRemoved = item.removed.contains(option);
    return ChoicePill(
      key: ValueKey('${item.studyKey}:${option.key}'),
      label: _script(option.text.of(widget.dialect)),
      speech: _speech,
      state: switch (item.picked) {
        null => isRemoved ? ChoiceState.dimmed : ChoiceState.idle,
        _ when option == item.preposition => ChoiceState.correct,
        final picked when option == picked => ChoiceState.wrong,
        _ => ChoiceState.dimmed,
      },
      onTap: item.isAnswered || isRemoved ? null : () => _pick(option),
    );
  }

  /// What the right preposition means, and the picked one with an example.
  String _note() {
    final item = _item;
    final picked = item.picked!;
    final example = picked.sentences.first.of(widget.dialect);
    return [
      N.t('noteMeaning', inserts: [
        _script(item.answer),
        N.t(item.preposition.meaningKey),
      ]),
      N.t('noteMeaningExample', inserts: [
        _script(picked.text.of(widget.dialect)),
        N.t(picked.meaningKey),
        _script(
          example.replaceFirst('_', picked.text.of(widget.dialect)),
        ),
        N.t(picked.translationKey(0)),
      ]),
    ].join(' ');
  }
}
