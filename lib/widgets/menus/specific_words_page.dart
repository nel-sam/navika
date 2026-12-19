import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/words/case_words.dart';
import 'package:navika/models/models.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/cases/case_drill_item.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/alphabetical.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/menus/study_store_builder.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_pill_button.dart';
import 'package:navika/widgets/shared/nav_section_header.dart';

/// Picks nouns, adjectives, possessives and demonstratives, then drills them in sentences of every case.
class SpecificWordsPage extends StatefulWidget {
  const SpecificWordsPage({super.key});

  @override
  State<SpecificWordsPage> createState() => _SpecificWordsPageState();
}

class _SpecificWordsPageState extends State<SpecificWordsPage> {
  final Set<CaseWord> _selected = {};

  /// The keys of the collapsed sections' titles.
  final Set<String> _closed = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: StudyStoreBuilder(builder: _buildContent)),
    );
  }

  Widget _buildContent(Settings settings, StudyStore store) {
    final colorScheme = Theme.of(context).colorScheme;
    final pool = allWordsPool(
      dialect: settings.dialectType,
      isPremium: settings.isPremium,
    );
    final practiced = <Object>{
      for (final combo in pool)
        for (final part in combo.sentenceParts)
          if (part.isCorrectable && part.actualObject != null)
            part.actualObject as Object,
    };

    Widget section(String titleKey, Color color, List<CaseWord> words) {
      final isOpen = !_closed.contains(titleKey);
      final named = [
        for (final word in words)
          if (word.dictionary(settings.dialectType, practiced) case final name?)
            (word: word, name: name),
      ]..sort((a, b) => compareAlphabetically(a.name, b.name));
      return _WordSection(
        title: N.t(titleKey),
        color: color,
        isOpen: isOpen,
        onToggle: () => setState(
          () => isOpen ? _closed.add(titleKey) : _closed.remove(titleKey),
        ),
        chips: [
          for (final (:word, :name) in named)
            _WordChip(
              name: name,
              isSelected: _selected.contains(word),
              // Some words are only in premium sentences.
              onSelected: practiced.any(word.matches)
                  ? (selected) => setState(() =>
                      selected ? _selected.add(word) : _selected.remove(word))
                  : null,
            ),
        ],
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
          child: NavPageHeader(
            title: N.t('specificWords'),
            trailing: [
              if (_selected.isNotEmpty)
                TextButton(
                  onPressed: () => setState(_selected.clear),
                  child: Text(N.t('clear')),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(top: 4, bottom: 16),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
                child: Text(
                  N.t('specificWordsDesc'),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              section('nouns', colorScheme.primary, CaseWord.nouns),
              section('adjectives', colorScheme.secondary, CaseWord.adjectives),
              section('possessivePronouns', colorScheme.tertiary,
                  CaseWord.possessives),
              section('demonstrativePronouns', colorScheme.inverseSurface,
                  CaseWord.demonstratives),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: _startButton(pool, store),
        ),
      ],
    );
  }

  Widget _startButton(List<PANCombo> pool, StudyStore store) {
    final count = sentencesWith(_selected, pool).length;
    return NavPillButton(
      label: count == 0
          ? N.t('practice')
          : '${N.t('practice')} · ${count == 1 ? N.t('oneSentence') : N.t(
              'sentenceCount',
              inserts: ['$count'],
            )}',
      onPressed: count == 0
          ? null
          : () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CaseDrill.words(
                    words: _selected.toList(),
                    title: N.t('specificWords'),
                    store: store,
                  ),
                ),
              ),
    );
  }
}

class _WordSection extends StatelessWidget {
  const _WordSection({
    required this.title,
    required this.color,
    required this.isOpen,
    required this.onToggle,
    required this.chips,
  });

  final String title;
  final Color color;
  final bool isOpen;
  final VoidCallback onToggle;
  final List<Widget> chips;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NavSectionHeader(
          title: title,
          count: chips.length,
          indicatorColor: color,
          expanded: isOpen,
          onPressed: onToggle,
        ),
        if (isOpen)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
            child: Wrap(spacing: 8, runSpacing: 4, children: chips),
          ),
      ],
    );
  }
}

class _WordChip extends StatelessWidget {
  const _WordChip({
    required this.name,
    required this.isSelected,
    required this.onSelected,
  });

  final String name;
  final bool isSelected;

  /// Null grays the chip out.
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return FilterChip(
      label: Text(name),
      selected: isSelected,
      onSelected: onSelected,
      showCheckmark: false,
      shape: const StadiumBorder(),
      side: BorderSide(
        color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
      ),
      backgroundColor: colorScheme.surfaceContainerLow,
      selectedColor: colorScheme.primary,
      labelStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: onSelected == null
            ? colorScheme.onSurface.withValues(alpha: 0.38)
            : isSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurface,
      ),
    );
  }
}
