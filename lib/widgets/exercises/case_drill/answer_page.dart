import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/words/numbers.dart';
import 'package:navika/models/adjective.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/noun.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/ending_span.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/uniform_font_size.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/declension_guide.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_guide.dart';
import 'package:navika/widgets/shared/nav_card.dart';
import 'package:navika/widgets/shared/nav_chart_button.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// How one word declines: its forms per case, in the order of [CaseInfo.all].
class WordDeclension {
  const WordDeclension({
    required this.dictionary,
    required this.rows,
    required this.usedCase,
    required this.usesPlural,
  });

  final String dictionary;
  final List<({CaseInfo info, List<String> singular, List<String> plural})>
      rows;

  /// The case and number the sentence uses.
  final Cases usedCase;
  final bool usesPlural;

  /// False for words like "dva", whose forms don't come in two numbers.
  bool get hasPlural => rows.any(
        (row) => row.plural.join() != row.singular.join(),
      );

  /// The declension of the word in [blank] of a counting sentence; null for a
  /// number that never changes.
  static WordDeclension? of(
    CaseDrillItem item,
    int blank,
    DialectType dialect,
  ) {
    final part = item.part(blank);
    final count = item.count;
    switch (part.actualObject) {
      case Noun noun:
        return WordDeclension(
          dictionary: noun.dictionary,
          rows: [
            for (final info in CaseInfo.all)
              (
                info: info,
                singular: noun.getDeclensionObject(info.caseType).singular,
                plural: noun.getDeclensionObject(info.caseType).plural,
              ),
          ],
          usedCase: part.caseType,
          usesPlural: count == null
              ? item.combo.isPlural
              : !CardinalNumbersBank.takesSingularNoun(count),
        );
      case Adjective number:
        // In 21, 31… only the last word changes, the way 1 does.
        final declined = number.dictionary.endsWith(' jedan')
            ? CardinalNumbersBank.jedan
            : number;
        if (declined != CardinalNumbersBank.jedan &&
            declined != CardinalNumbersBank.dva) {
          return null;
        }
        // The bank lists both spellings of the feminine "two".
        final otherDialect = dialect == DialectType.Serbia
            ? const {'dvije', 'dvjema'}
            : const {'dve', 'dvema'};
        List<String> own(List<String> forms) => [
              for (final form in forms)
                if (!otherDialect.contains(form)) form,
            ];
        return WordDeclension(
          dictionary: declined.dictionary,
          rows: [
            for (final info in CaseInfo.all)
              () {
                final declension = declined.getDeclensionObject(
                  info.caseType,
                  item.combo.isAnimate,
                );
                final forms = switch (item.combo.gender) {
                  Genders.Feminine => declension.feminine!,
                  Genders.Neuter => declension.neuter!,
                  _ => declension.masculine,
                };
                return (
                  info: info,
                  singular: own(forms.singular),
                  plural: own(forms.plural),
                );
              }(),
          ],
          usedCase: part.caseType,
          usesPlural: false,
        );
      default:
        return null;
    }
  }
}

/// The answer to a counting sentence, and the declension of one word in it.
class AnswerPage extends StatelessWidget {
  const AnswerPage({
    super.key,
    required this.item,
    required this.blank,
    required this.dialect,
    required this.display,
  });

  final CaseDrillItem item;

  /// The blank whose word is declined.
  final int blank;
  final DialectType dialect;
  final ExerciseDisplaySettings display;

  String _script(String text) => display.showCyrillic ? toCyrillic(text) : text;

  @override
  Widget build(BuildContext context) {
    final isNoun = item.part(blank).actualObject is Noun;
    final declension = WordDeclension.of(item, blank, dialect);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('answer')),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
                children: [
                  _buildAnswer(context),
                  const SizedBox(height: 22),
                  _buildWord(context, declension),
                  const SizedBox(height: 10),
                  if (declension != null)
                    _DeclensionTable(declension: declension, script: _script)
                  else
                    NavCard(child: Text(N.t('numberStandardForm'))),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: NavChartButton(
                text: N.t(isNoun ? 'declensionGuide' : 'numberGuide'),
                chart: (_) => isNoun
                    ? DeclensionGuide(
                        dialect: dialect,
                        startingCase: item.part(blank).caseType,
                      )
                    : NumberGuide(
                        dialect: dialect,
                        initialTab: NumberGuideTab.counting,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswer(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textColor = colorScheme.onInverseSurface;
    final answerStyle = TextStyle(
      color: NavikaThemeColors.of(context).numbersAccent,
    );
    final parts = item.combo.sentenceParts;

    return NavHeroCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            Text(
              N.t('correctAnswer'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: colorScheme.inversePrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text.rich(
              TextSpan(
                children: [
                  for (final (index, part) in parts.indexed) ...[
                    if (index > 0) const TextSpan(text: ' '),
                    part.isCorrectable
                        ? TextSpan(
                            text: _script(part.correctValues.first),
                            style: answerStyle,
                          )
                        : TextSpan(text: _script(part.displayValue.trim())),
                  ],
                ],
              ),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                height: 1.3,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
                color: textColor,
              ),
            ),
            if (display.showTranslations &&
                item.combo.translation.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                item.combo.translation,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: textColor.withValues(alpha: 0.8),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The word and its meaning, and the case the sentence needs it in.
  Widget _buildWord(BuildContext context, WordDeclension? declension) {
    final colorScheme = Theme.of(context).colorScheme;
    final object = item.part(blank).actualObject;
    final key = object is Noun ? object.translationKey : null;
    final meaning = object is Noun
        ? key != null && display.showTranslations
            ? N.t(key)
            : ''
        : '${CardinalNumbersBank.values[object.dictionary] ?? ''}';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: _script(object.dictionary as String),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (meaning.isNotEmpty) TextSpan(text: ' $meaning'),
                ],
              ),
              style: TextStyle(
                fontSize: 18,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          if (declension != null) ...[
            const SizedBox(width: 10),
            Text(
              N.t(
                'hereCase',
                inserts: [
                  CaseInfo.of(declension.usedCase).name.toLowerCase(),
                ],
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: colorScheme.primary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DeclensionTable extends StatelessWidget {
  const _DeclensionTable({required this.declension, required this.script});

  final WordDeclension declension;
  final String Function(String text) script;

  static const _padding = 16.0;
  static const _iconWidth = 24.0 + 8;
  static const _columnGap = 8.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = NavikaThemeColors.of(context);
    final hasPlural = declension.hasPlural;
    final headingStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w800,
      letterSpacing: 1,
      color: colorScheme.onSurfaceVariant,
    );
    const nameStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w700);
    const formStyle = TextStyle(fontSize: 17, fontWeight: FontWeight.w900);

    return NavCard(
      padding: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth - 2 * _padding;
          final caseWidth = width * 0.43;
          final formWidth = (width - caseWidth) / (hasPlural ? 2 : 1);
          final nameSize = uniformFontSize(
            context,
            texts: CaseInfo.all.map((info) => info.name),
            maxWidth: caseWidth - _iconWidth - _columnGap,
            style: nameStyle,
          );
          final formSize = uniformFontSize(
            context,
            texts: [
              for (final row in declension.rows)
                for (final form in [...row.singular, ...row.plural])
                  script(form),
            ],
            maxWidth: formWidth - _columnGap,
            style: formStyle,
          );

          Widget cell(List<String> forms, {required bool isUsed}) => SizedBox(
                width: formWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final form in forms)
                      if (form.isNotEmpty)
                        Text.rich(
                          endingSpan(
                            stem: script(declension.dictionary),
                            form: script(form),
                            endingColor: colors.ending,
                          ),
                          maxLines: 1,
                          style: formStyle.copyWith(
                            fontSize: formSize,
                            fontWeight:
                                isUsed ? FontWeight.w900 : FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                  ],
                ),
              );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(_padding, 14, _padding, 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: caseWidth,
                      child: Text(
                        N.t('caseHeading').toUpperCase(),
                        style: headingStyle,
                      ),
                    ),
                    for (final heading
                        in hasPlural ? ['singular', 'plural'] : ['forms'])
                      SizedBox(
                        width: formWidth,
                        child: Text(
                          N.t(heading).toUpperCase(),
                          maxLines: 1,
                          style: headingStyle,
                        ),
                      ),
                  ],
                ),
              ),
              for (final row in declension.rows)
                Container(
                  constraints: const BoxConstraints(minHeight: 46),
                  padding: const EdgeInsets.symmetric(
                    horizontal: _padding,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: row.info.caseType == declension.usedCase
                        ? colors.caseColors(Cases.Nom).container
                        : null,
                    border: Border(
                      top: BorderSide(color: colorScheme.outlineVariant),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: caseWidth,
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              row.info.smallMotifAsset,
                              width: 24,
                              height: 24,
                              excludeFromSemantics: true,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              row.info.name,
                              maxLines: 1,
                              style: nameStyle.copyWith(
                                fontSize: nameSize,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      cell(
                        row.singular,
                        isUsed: row.info.caseType == declension.usedCase &&
                            !declension.usesPlural,
                      ),
                      if (hasPlural)
                        cell(
                          row.plural,
                          isUsed: row.info.caseType == declension.usedCase &&
                              declension.usesPlural,
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
