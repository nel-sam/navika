import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/number_guide/guide_examples.dart';
import 'package:navika/widgets/shared/nav_card.dart';

/// What each number does to the noun after it.
class CountingTab extends StatelessWidget {
  const CountingTab({super.key, required this.dialect});

  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSerbian = dialect == DialectType.Serbia;
    final two = isSerbian ? 'dve' : 'dvije';

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Text(
          N.t('guideCountingIntro'),
          style: TextStyle(
            fontSize: 16,
            height: 1.4,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),
        _RuleCard(
          tile: '1',
          title: N.t('guideCount1Title'),
          description: N.t('guideCount1Desc'),
          examples: const [
            (text: '**jedan** predmet', translation: 'one_object'),
            (text: '**jedna** torta', translation: 'one_cake'),
            (text: 'Imam **jednu** tort**u**', translation: 'have_one_cake'),
          ],
        ),
        _RuleCard(
          tile: '2',
          title: N.t('guideGenSingular'),
          description:
              N.t(isSerbian ? 'guideCount2DescSerbian' : 'guideCount2Desc'),
          examples: [
            (text: 'dva muškarc**a**', translation: 'two_men'),
            (text: '$two žen**e**', translation: 'two_women'),
            (text: 'dva piv**a**', translation: 'two_beers'),
          ],
        ),
        _RuleCard(
          tile: '3–4',
          title: N.t('guideGenSingular'),
          description: N.t('numberStandardForm'),
          examples: const [
            (text: 'tri predmet**a**', translation: 'three_objects'),
            (text: 'četiri predmet**a**', translation: 'four_objects'),
          ],
        ),
        _RuleCard(
          tile: '5+',
          title: N.t('guideGenPlural'),
          description: N.t('numberStandardForm'),
          examples: const [
            (text: 'pet gradov**a**', translation: 'five_cities'),
          ],
        ),
        _RuleCard(
          icon: Icons.palette_outlined,
          title: N.t('guideAdjectivesTitle'),
          description: N.t('guideAdjectivesDesc'),
          examples: const [
            (text: 'dva skup**a** vin**a**', translation: 'two_wines'),
            (text: 'četiri mal**a** ps**a**', translation: 'four_dogs'),
            (text: 'tri dobr**e** žen**e**', translation: 'three_good_women'),
            (text: 'pet mal**ih** pas**a**', translation: 'five_dogs'),
            (text: 'pet dobr**ih** žen**a**', translation: 'five_good_women'),
          ],
        ),
        _RuleCard(
          icon: Icons.cake_outlined,
          title: N.t('guideAgesTitle'),
          description: N.t('guideAgesDesc'),
          examples: [
            (text: 'Imam jednu godin**u**', translation: 'age1'),
            (text: 'Imam $two godin**e**', translation: 'age2'),
            (text: 'Imam pet godin**a**', translation: 'age5'),
            (text: 'Imam dvadeset i jednu godin**u**', translation: 'age21'),
            (text: 'Imam trideset i četiri godin**e**', translation: 'age34'),
          ],
        ),
      ],
    );
  }
}

/// One counting rule: how many it is for, the rule and examples of it.
class _RuleCard extends StatelessWidget {
  const _RuleCard({
    this.tile = '',
    this.icon,
    required this.title,
    required this.description,
    required this.examples,
  });

  /// The numbers the rule is for, unless it has an [icon] instead.
  final String tile;
  final IconData? icon;
  final String title;

  /// May hold **bold** words.
  final String description;
  final List<GuideExample> examples;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = NavikaThemeColors.of(context);
    final tileText = colorScheme.brightness == Brightness.dark
        ? colors.onNumbersContainer
        : colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: NavCard(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  constraints: const BoxConstraints(minWidth: 52),
                  height: 52,
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: colors.numbersContainer,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: colors.numbersLedge,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    widthFactor: 1,
                    child: icon != null
                        ? Icon(icon, color: tileText)
                        : Text(
                            tile,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: tileText,
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.3,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text.rich(
                        TextSpan(
                          children: boldMarkup(
                            description,
                            boldStyle:
                                const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.35,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GuideExamples(examples: examples),
          ],
        ),
      ),
    );
  }
}
