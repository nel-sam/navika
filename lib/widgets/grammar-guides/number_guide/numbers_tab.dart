import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/number_guide/guide_examples.dart';
import 'package:navika/widgets/grammar-guides/number_guide/number_tile.dart';
import 'package:navika/widgets/shared/nav_card.dart';
import 'package:navika/widgets/shared/nav_section_header.dart';

/// The numbers themselves, in sections that open and close.
class NumbersTab extends StatefulWidget {
  const NumbersTab({super.key, required this.dialect});

  final DialectType dialect;

  @override
  State<NumbersTab> createState() => _NumbersTabState();
}

class _NumbersTabState extends State<NumbersTab> {
  static const _zeroToTen = [
    'nula', 'jedan', 'dva', 'tri', 'četiri', 'pet', 'šest', 'sedam', 'osam',
    'devet', 'deset', //
  ];

  /// What comes before "-naest" in 11 to 19.
  static const _teenStems = [
    'jeda', 'dva', 'tri', 'četr', 'pet', 'šes', 'sedam', 'osam', 'devet', //
  ];

  /// What comes before "-deset" in 20 to 90.
  static const _tenStems = [
    'dva', 'tri', 'četr', 'pe', 'šez', 'sedam', 'osam', 'deve', //
  ];

  static const _ordinals = [
    'prvi', 'drugi', 'treći', 'četvrti', 'peti', 'šesti', 'sedmi', 'osmi',
    'deveti', 'deseti', //
  ];

  /// Section titles that are closed; the rarely needed ordinals start so.
  final Set<String> _closed = {'ordinals'};

  /// "A thousand": Serbian says hiljadu, Croatian tisuću, and Bosnian
  /// both.
  String get _thousand => switch (widget.dialect) {
        DialectType.Serbia => 'hiljadu',
        DialectType.Croatia => 'tisuću',
        DialectType.Bosnia => 'hiljadu / tisuću',
      };

  /// Dates with the month names of the dialect.
  List<GuideExample> get _dates {
    final isCroatian = widget.dialect == DialectType.Croatia;
    final (january, may, june, december) = isCroatian
        ? ('siječnja', 'svibnja', 'lipnja', 'prosinca')
        : ('januara', 'maja', 'juna', 'decembra');
    return [
      (text: 'prv**og** $january', translation: 'jan1'),
      (text: 'dvanaest**og** $may', translation: 'may12'),
      (text: 'treć**eg** $june', translation: 'jun3'),
      (text: 'dvadeset sedm**og** $december', translation: 'dec27'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = NavikaThemeColors.of(context);
    final isDark = colorScheme.brightness == Brightness.dark;
    final amberText =
        isDark ? colors.onNumbersContainer : colorScheme.onSurface;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        ..._section(
          title: 'guide0to10',
          color: colors.numbersAccent,
          children: [
            _tileGrid(
              columns: 4,
              tiles: [
                for (final (value, word) in _zeroToTen.indexed)
                  NumberTile(
                    digits: '$value',
                    stem: word,
                    tileColor: colors.numbersContainer,
                    ledgeColor: colors.numbersLedge,
                    textColor: amberText,
                    digitColor: colors.onNumbersContainer,
                  ),
              ],
            ),
          ],
        ),
        ..._section(
          title: 'guide11to19',
          // The ink of the tiles disappears on the dark page.
          color: isDark ? colors.verbsStitch : colorScheme.inverseSurface,
          description: 'guideTeensDesc',
          children: [
            _tileGrid(
              columns: 3,
              tiles: [
                for (final (index, stem) in _teenStems.indexed)
                  NumberTile(
                    digits: '${11 + index}',
                    stem: stem,
                    suffix: 'naest',
                    tileColor: colorScheme.inverseSurface,
                    ledgeColor: colors.heroLedge,
                    textColor: colorScheme.onInverseSurface,
                    digitColor: colors.numbersAccent,
                    suffixColor: colors.numbersAccent,
                  ),
              ],
            ),
          ],
        ),
        ..._section(
          title: 'guideTens',
          color: colors.tensTile,
          description: 'guideTensDesc',
          children: [
            _tileGrid(
              columns: 3,
              tiles: [
                for (final (index, stem) in _tenStems.indexed)
                  NumberTile(
                    digits: '${20 + index * 10}',
                    stem: stem,
                    suffix: 'deset',
                    tileColor: colors.tensTile,
                    ledgeColor: colors.heroLedge,
                    textColor: Colors.white,
                    digitColor: _tensSuffix,
                    suffixColor: _tensSuffix,
                  ),
              ],
            ),
          ],
        ),
        ..._section(
          title: 'guideInBetween',
          color: colors.ending,
          description: 'guideInBetweenDesc',
          children: [
            _NumberRows(
              rows: [
                ('23', 'dvadeset **i** tri', N.t('guide23')),
                ('75', 'sedamdeset **i** pet', N.t('guide75')),
              ],
            ),
          ],
        ),
        ..._section(
          title: 'guideHundreds',
          color: colorScheme.onSurfaceVariant,
          children: [
            _NumberRows(
              rows: [
                ('100', 'sto', N.t('guide100')),
                ('1000', _thousand, N.t('guide1000')),
              ],
            ),
          ],
        ),
        ..._section(
          title: 'ordinals',
          color: colors.caseColors(Cases.Aku).accent,
          description: 'guideOrdinalsDesc',
          children: [
            _NumberRows(
              rows: [
                for (final (index, word) in _ordinals.indexed)
                  ('${index + 1}.', word, N.t('ordinal_${index + 1}')),
              ],
            ),
            const SizedBox(height: 14),
            _ExampleCard(
              title: N.t('guideAgreementTitle'),
              description: N.t('guideAgreementDesc'),
              examples: const [
                (text: 'prv**i** dan', translation: 'first_day'),
                (text: 'pet**a** knjiga', translation: 'fifth_book'),
                (text: 'pet**e** knjige', translation: 'of_fifth_book'),
              ],
            ),
            const SizedBox(height: 14),
            _ExampleCard(
              title: N.t('guideDatesTitle'),
              description: N.t('guideDatesDesc'),
              examples: _dates,
            ),
          ],
        ),
      ],
    );
  }

  static const _tensSuffix = Color(0xFFA9DDEC);

  /// [title] and [description] are translation keys.
  List<Widget> _section({
    required String title,
    required Color color,
    String? description,
    required List<Widget> children,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isOpen = !_closed.contains(title);
    return [
      NavSectionHeader(
        title: N.t(title),
        indicatorColor: color,
        expanded: isOpen,
        onPressed: () => setState(
          () => isOpen ? _closed.add(title) : _closed.remove(title),
        ),
      ),
      if (isOpen)
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (description != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text.rich(
                    TextSpan(
                      children: boldMarkup(
                        N.t(description),
                        boldStyle: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: NavikaThemeColors.of(context).ending,
                        ),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ...children,
            ],
          ),
        ),
    ];
  }

  Widget _tileGrid({required int columns, required List<Widget> tiles}) {
    // Grows with the system text size, so the words stay readable.
    final height = MediaQuery.textScalerOf(context).scale(44) + 26;
    return GridView.builder(
      shrinkWrap: true,
      primary: false,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisExtent: height,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: tiles.length,
      itemBuilder: (_, index) => tiles[index],
    );
  }
}

/// Numbers one under another: digits, the word and what it means.
class _NumberRows extends StatelessWidget {
  const _NumberRows({required this.rows});

  /// Digits, the word with its highlight between `**`, and the meaning.
  final List<(String, String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          for (final (index, (digits, word, meaning)) in rows.indexed) ...[
            if (index > 0)
              Divider(height: 1, color: colorScheme.outlineVariant),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: MediaQuery.textScalerOf(context).scale(66),
                    child: Text(
                      digits,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: boldMarkup(
                              word,
                              boldStyle: TextStyle(
                                color: NavikaThemeColors.of(context).ending,
                              ),
                            ),
                          ),
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          meaning,
                          style: TextStyle(
                            fontSize: 15,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.title,
    required this.description,
    required this.examples,
  });

  final String title;
  final String description;
  final List<GuideExample> examples;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w900,
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            description,
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          GuideExamples(examples: examples),
        ],
      ),
    );
  }
}
