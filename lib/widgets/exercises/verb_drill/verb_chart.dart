import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/ending_span.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/uniform_font_size.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/shared/nav_card.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/stitch_border.dart';

/// Every form of one verb in the present, past and future, with the endings
/// picked out.
class VerbChart extends StatelessWidget {
  const VerbChart({super.key, required this.verb, required this.dialect});

  final Verb verb;
  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final labels = SbcLabels(dialect);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('verbChart')),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
                children: [
                  _buildHero(context),
                  const SizedBox(height: 14),
                  _TenseCard(
                    title: N.t('present'),
                    label: labels.presentTense,
                    child: _buildPresent(context),
                  ),
                  const SizedBox(height: 14),
                  _TenseCard(
                    title: N.t('past'),
                    label: labels.pastTense,
                    child: _PastTable(participles: verb.pastPerfect),
                  ),
                  const SizedBox(height: 14),
                  _TenseCard(
                    title: N.t('future'),
                    label: labels.futureTense,
                    child: _buildFuture(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final stitch = NavikaThemeColors.of(context).verbsStitch;
    final subtitle = [
      verb.getTranslation(context).toString().toLowerCase(),
      if (verb.verbPerfectiveType == VerbPerfectiveTypes.Perfective)
        N.t('perfective').toLowerCase(),
      if (verb.verbPerfectiveType == VerbPerfectiveTypes.Imperfective)
        N.t('imperfective').toLowerCase(),
      if (verb.isIrregular) N.t('irregular').toLowerCase(),
    ].join(', ');

    return NavHeroCard(
      child: Column(
        children: [
          StitchBorder(color: stitch),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    verb.infinitive,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 48,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.4,
                      color: colorScheme.onInverseSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.inversePrimary,
                  ),
                ),
              ],
            ),
          ),
          StitchBorder(color: stitch, pointsDown: false),
        ],
      ),
    );
  }

  Widget _buildPresent(BuildContext context) {
    final present = verb.present;
    final stem = sharedStem([
      present.ja,
      present.ti,
      present.on,
      present.mi,
      present.vi,
      present.oni,
    ]);
    final ending = NavikaThemeColors.of(context).ending;
    _PersonForm form(String pronoun, String text) => (
          text: '$pronoun $text',
          pronoun: pronoun,
          rest: [endingSpan(stem: stem, form: text, endingColor: ending)],
        );
    return _PersonColumns(
      singular: [
        form('ja', present.ja),
        form('ti', present.ti),
        form('on', present.on),
      ],
      plural: [
        form('mi', present.mi),
        form('vi', present.vi),
        form('oni', present.oni),
      ],
    );
  }

  Widget _buildFuture(BuildContext context) {
    final ending = NavikaThemeColors.of(context).ending;
    _PersonForm form(String pronoun, String auxiliary) => (
          text: '$pronoun $auxiliary ${verb.infinitive}',
          pronoun: pronoun,
          rest: [
            TextSpan(text: auxiliary, style: TextStyle(color: ending)),
            TextSpan(text: ' ${verb.infinitive}'),
          ],
        );
    return _PersonColumns(
      singular: [form('ja', 'ću'), form('ti', 'ćeš'), form('on', 'će')],
      plural: [form('mi', 'ćemo'), form('vi', 'ćete'), form('oni', 'će')],
    );
  }
}

TextStyle _headingStyle(BuildContext context) => TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w800,
      letterSpacing: 1,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

class _TenseCard extends StatelessWidget {
  const _TenseCard({
    required this.title,
    required this.label,
    required this.child,
  });

  final String title;

  /// The tense's name in the language.
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.4,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

/// One line of a chart: [text] in full, for measuring, and its two parts.
typedef _PersonForm = ({String text, String pronoun, List<InlineSpan> rest});

/// The three singular persons beside the three plural ones.
class _PersonColumns extends StatelessWidget {
  const _PersonColumns({required this.singular, required this.plural});

  final List<_PersonForm> singular;
  final List<_PersonForm> plural;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const formStyle = TextStyle(fontSize: 18, fontWeight: FontWeight.w800);

    return LayoutBuilder(
      builder: (context, constraints) {
        final fontSize = uniformFontSize(
          context,
          texts: [...singular, ...plural].map((form) => form.text),
          maxWidth: (constraints.maxWidth - 2 * _gap - 2) / 2,
          style: formStyle,
        );

        Widget column(String heading, List<_PersonForm> forms) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(N.t(heading).toUpperCase(), style: _headingStyle(context)),
                for (final form in forms)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${form.pronoun} ',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          ...form.rest,
                        ],
                      ),
                      maxLines: 1,
                      style: formStyle.copyWith(
                        fontSize: fontSize,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
              ],
            );

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: column('singular', singular)),
              Container(
                width: 2,
                margin: const EdgeInsets.symmetric(horizontal: _gap),
                color: colorScheme.outlineVariant,
              ),
              Expanded(child: column('plural', plural)),
            ],
          ),
        );
      },
    );
  }
}

/// The past: a form of "biti" per person, then a participle per gender.
class _PastTable extends StatelessWidget {
  const _PastTable({required this.participles});

  final ParticipleSet participles;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ending = NavikaThemeColors.of(context).ending;
    final p = participles;
    final stem = sharedStem([
      p.singularMasc,
      p.singularFem,
      p.ono,
      p.pluralMasc,
      p.pluralFem,
      p.onaPl,
    ]);
    // The neuter is only used for the third person.
    final rows = [
      ('ja', 'sam', [p.singularMasc, p.singularFem]),
      ('ti', 'si', [p.singularMasc, p.singularFem]),
      ('on/ona/ono', 'je', [p.singularMasc, p.singularFem, p.ono]),
      ('mi', 'smo', [p.pluralMasc, p.pluralFem]),
      ('vi', 'ste', [p.pluralMasc, p.pluralFem]),
      ('oni/one/ona', 'su', [p.pluralMasc, p.pluralFem, p.onaPl]),
    ];
    const pronounStyle = TextStyle(fontSize: 15, fontWeight: FontWeight.w500);
    const formStyle = TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.3,
    );
    const columnGap = 6.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final firstColumn = width * 0.35;
        final formColumn = (width - firstColumn) / 3;
        final pronounSize = uniformFontSize(
          context,
          // Measured in the bold weight of the verb, the wider of the two.
          texts: [for (final (pronoun, verb, _) in rows) '$pronoun $verb'],
          maxWidth: firstColumn - columnGap,
          style: pronounStyle.copyWith(fontWeight: FontWeight.w800),
        );
        final formSize = uniformFontSize(
          context,
          texts: [for (final (_, _, forms) in rows) ...forms],
          maxWidth: formColumn - columnGap,
          style: formStyle,
        );

        Widget line({
          required Widget first,
          required List<Widget> cells,
          bool isLast = false,
        }) =>
            Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: isLast
                  ? null
                  : BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: colorScheme.outlineVariant),
                      ),
                    ),
              child: Row(
                children: [
                  SizedBox(width: firstColumn, child: first),
                  for (final cell in cells)
                    SizedBox(width: formColumn, child: cell),
                ],
              ),
            );

        return Column(
          children: [
            line(
              first: const SizedBox.shrink(),
              cells: [
                for (final gender in const ['masc', 'fem', 'neut'])
                  Text(
                    N.t(gender).toUpperCase(),
                    maxLines: 1,
                    style: _headingStyle(context),
                  ),
              ],
            ),
            for (final (pronoun, auxiliary, forms) in rows)
              line(
                isLast: pronoun == rows.last.$1,
                first: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '$pronoun '),
                      TextSpan(
                        text: auxiliary,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: ending,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  style: pronounStyle.copyWith(
                    fontSize: pronounSize,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                cells: [
                  for (final form in forms)
                    Text.rich(
                      endingSpan(stem: stem, form: form, endingColor: ending),
                      maxLines: 1,
                      style: formStyle.copyWith(
                        fontSize: formSize,
                        color: colorScheme.onSurface,
                      ),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}
