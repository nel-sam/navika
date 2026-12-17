import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/cyrillic_bank.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/cyrillic/letter_block.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_section_header.dart';

/// The Latin and Cyrillic alphabets side by side. Given a sentence, it also
/// shows the sentence in both scripts and the letters it uses first.
class CyrillicChart extends StatefulWidget {
  const CyrillicChart({
    super.key,
    this.latinString = '',
    this.cyrillicString = '',
  });

  final String latinString;
  final String cyrillicString;

  @override
  State<CyrillicChart> createState() => _CyrillicChartState();
}

class _CyrillicChartState extends State<CyrillicChart> {
  bool _sentenceExpanded = true;
  bool _allExpanded = true;

  bool get _hasSentence => widget.cyrillicString.isNotEmpty;

  /// The letters of the sentence, in alphabet order.
  List<MapEntry<String, String>> get _sentenceLetters {
    final sentence = widget.cyrillicString.toLowerCase();
    return [
      for (final entry in latinCyrillicMap.entries)
        if (sentence.contains(entry.value)) entry,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sentenceLetters = _hasSentence ? _sentenceLetters : const [];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 18, 8),
              child: NavPageHeader(title: N.t('cyrillicChart')),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  if (_hasSentence) ...[
                    SliverToBoxAdapter(child: _buildSentence()),
                    SliverToBoxAdapter(
                      child: NavSectionHeader(
                        title: N.t('lettersInSentence'),
                        count: sentenceLetters.length,
                        indicatorColor: colorScheme.primary,
                        expanded: _sentenceExpanded,
                        onPressed: () => setState(
                          () => _sentenceExpanded = !_sentenceExpanded,
                        ),
                      ),
                    ),
                    if (_sentenceExpanded)
                      _LetterGrid(
                        letters: [...sentenceLetters],
                        tileColor: colorScheme.primary,
                        // inversePrimary is too close to primary in dark mode.
                        latinColor:
                            colorScheme.onPrimary.withValues(alpha: 0.75),
                        cyrillicColor: colorScheme.onPrimary,
                      ),
                  ],
                  SliverToBoxAdapter(
                    child: NavSectionHeader(
                      title: N.t('allLetters'),
                      count: latinCyrillicMap.length,
                      indicatorColor: colorScheme.inverseSurface,
                      expanded: _allExpanded,
                      onPressed: () =>
                          setState(() => _allExpanded = !_allExpanded),
                    ),
                  ),
                  if (_allExpanded)
                    _LetterGrid(
                      letters: latinCyrillicMap.entries.toList(),
                      tileColor: colorScheme.inverseSurface,
                      latinColor: colorScheme.inversePrimary,
                      cyrillicColor: colorScheme.onInverseSurface,
                    ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The sentence in Latin and in Cyrillic.
  Widget _buildSentence() {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              N.t('thisSentence').toUpperCase(),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.1,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.latinString,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.cyrillicString,
              style: TextStyle(
                fontSize: 24,
                height: 1.25,
                fontWeight: FontWeight.w900,
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LetterGrid extends StatelessWidget {
  const _LetterGrid({
    required this.letters,
    required this.tileColor,
    required this.latinColor,
    required this.cyrillicColor,
  });

  final List<MapEntry<String, String>> letters;
  final Color tileColor;
  final Color latinColor;
  final Color cyrillicColor;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
          childAspectRatio: 1,
        ),
        itemCount: letters.length,
        itemBuilder: (context, index) => LetterBlock(
          latin: letters[index].key,
          cyrillic: letters[index].value,
          tileColor: tileColor,
          latinColor: latinColor,
          cyrillicColor: cyrillicColor,
        ),
      ),
    );
  }
}
