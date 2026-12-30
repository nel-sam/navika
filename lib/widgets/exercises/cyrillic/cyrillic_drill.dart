import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cyrillic/cyrillic_drill_item.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/state/study/study_tuning.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_chart.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_hero_sentence.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_written_box.dart';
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
import 'package:navika/widgets/shared/study_result_recorder.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';

/// A session of sentences to write in Cyrillic, one letter at a time.
class CyrillicDrill extends StatelessWidget {
  const CyrillicDrill({super.key});

  @override
  Widget build(BuildContext context) => DrillLoader(
        builder: (data) => _CyrillicDrillSession(
          store: data.store,
          dialect: data.settings.dialectType,
          initialDisplay: data.display,
        ),
      );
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

class _CyrillicDrillSessionState extends State<_CyrillicDrillSession>
    with
        StudyResultRecorder<_CyrillicDrillSession>,
        DisplaySettingsState<_CyrillicDrillSession> {
  @override
  StudyStore get studyStore => widget.store;

  @override
  ExerciseDisplaySettings get initialDisplay => widget.initialDisplay;

  // Read once, so tuning that arrives mid-session waits for the next one.
  @override
  late final StudyMix studyMix = studyMixFor(StudyExercise.cyrillic);

  late final List<CyrillicDrillItem> _items = widget.store.session(
    [
      for (final sentence in cyrillicWordBank)
        CyrillicDrillItem(sentence, widget.dialect),
    ],
    (item) => item.studyKey,
    mix: studyMix,
  );
  int _index = 0;

  CyrillicDrillItem get _item => _items[_index];
  bool get _isLast => _index == _items.length - 1;

  void _next() {
    final item = _item;
    setState(() => item.attempt.leaveQuestion([item.answerField]));
    // Does nothing if the finished sentence was saved already.
    unawaited(saveResult(item.studyKey, item.attempt));
    if (_isLast) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _index++);
    }
  }

  void _pick(String letter) {
    final item = _item;
    setState(() => item.pick(letter));
    if (item.isDone) unawaited(_recordCompletion(item));
  }

  Future<void> _recordCompletion(CyrillicDrillItem item) async {
    item.attempt.completionHandled = true;
    await saveResult(item.studyKey, item.attempt);
    // The hero's mastery pills may have changed.
    if (mounted) setState(() {});
  }

  /// The chart with the letters of this sentence first, for the info button.
  CyrillicChart _buildSentenceChart(BuildContext context) => CyrillicChart(
        latinString: _item.latin,
        cyrillicString: _item.cyrillic,
      );

  void _showCoachTip() {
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
      linkDestination: _buildSentenceChart,
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final colorScheme = Theme.of(context).colorScheme;
    final threads = NavikaAnswerColors.of(context).cyrillic;
    final translation = item.sentence.translation;
    final note = _note();

    return ExerciseScaffold(
      header: DrillHeader(
        title: N.t('cyrillic'),
        onInfo: _showCoachTip,
        display: display,
        onDisplayChanged: setDisplay,
        hasScriptToggle: false,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  CyrillicHeroSentence(item: item),
                  if (display.showTranslations && translation.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      translation,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.inversePrimary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ExerciseCard(
            instruction: N.t(
              item.isDone
                  ? 'cyrillicDone'
                  : item.lastWrong != null
                      ? 'cyrillicTryAgain'
                      : 'cyrillicPickLetter',
            ),
            children: [
              CyrillicWrittenBox(text: item.written, isDone: item.isDone),
              if (!item.isDone) ...[
                const SizedBox(height: 12),
                ChoiceGrid(
                  columns: 3,
                  children: [
                    for (final (index, letter) in item.options.indexed)
                      _buildLetter(index, letter),
                  ],
                ),
              ],
              if (note != null) ...[
                const SizedBox(height: 12),
                AnswerNote(key: ValueKey(note), text: note),
              ],
            ],
          ),
        ],
      ),
      chartButton: note != null
          ? null
          : ExerciseChartButton(
              tooltip: N.t('cyrillicChart'),
              chart: (_) => const CyrillicChart(),
            ),
      actionsBuilder: (chart) => ExerciseActions(
        chart: chart,
        // Going back is free; only Next counts as leaving.
        onPrevious: _index == 0 ? null : () => setState(() => _index--),
        onHint: item.removable.isEmpty ? null : () => setState(item.hint),
        onNext: _next,
        nextLabel: N.t(_isLast ? 'finishSession' : 'next'),
      ),
    );
  }

  Widget _buildLetter(int index, String letter) {
    final item = _item;
    final isWrong = item.wrongTaps.contains(letter);
    final isRemoved = item.removed.contains(letter);
    return ChoicePill(
      // New for each letter, so no tap ripple stays on the next pills.
      key: ValueKey('letter-${item.position}-$index'),
      label: letter,
      speech: cyrillicSpeech,
      height: 52,
      radius: 18,
      fontSize: 30,
      state: isWrong
          ? ChoiceState.wrong
          : isRemoved
              ? ChoiceState.dimmed
              : ChoiceState.idle,
      onTap: isWrong || isRemoved ? null : () => _pick(letter),
    );
  }

  /// What the letter tapped by mistake is, or, in the end, how the
  /// sentence's lj, nj or dž is written.
  String? _note() {
    final item = _item;
    final next = item.next;
    final wrong = item.lastWrong;
    if (next != null && wrong != null) {
      final isUpper = wrong != wrong.toLowerCase();
      final latin = letterExamples.keys
          .firstWhere((latin) => toCyrillic(latin) == wrong.toLowerCase());
      return N.t(
        switch (latin) {
          'ć' || 'đ' => 'cyrillicNoteSofter',
          'č' || 'dž' => 'cyrillicNoteHarder',
          _ => 'cyrillicNoteLetter',
        },
        inserts: [
          wrong,
          isUpper ? N.capitalizeFirstLetter(latin) : latin,
          letterExamples[latin]!,
          next.latin,
        ],
      );
    }
    final word = item.isDone ? item.digraphWord : null;
    if (word == null) return null;
    final digraph = word.firstWhere((letter) => letter.latin.length > 1);
    final latin = word.map((letter) => letter.latin).join();
    return N.t('cyrillicNoteDigraph', inserts: [
      digraph.cyrillic,
      digraph.latin,
      latin,
      word.map((letter) => letter.cyrillic).join(),
      '${word.length}',
      '${latin.length}',
    ]);
  }
}
