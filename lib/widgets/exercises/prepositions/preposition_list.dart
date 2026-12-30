import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/utilities/speech_locales.dart';
import 'package:navika/widgets/shared/nav_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// Every preposition of the drills by the case it takes, with its meaning and
/// an example.
class PrepositionList extends StatelessWidget {
  const PrepositionList({super.key, required this.dialect, this.firstLevel});

  final DialectType dialect;

  /// The level being drilled, shown first.
  final PrepositionLevel? firstLevel;

  @override
  Widget build(BuildContext context) {
    final firstLevel = this.firstLevel;
    final levels = [
      if (firstLevel != null) firstLevel,
      for (final level in prepositionLevels)
        if (level != firstLevel) level,
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('prepositionList')),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                itemCount: levels.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) =>
                    _buildLevel(context, levels[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevel(BuildContext context, PrepositionLevel level) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '+ ${CaseInfo.of(level.caseType).name}',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              color: NavikaThemeColors.of(context)
                  .caseColors(level.caseType)
                  .accent,
            ),
          ),
          for (final preposition in level.prepositions) ...[
            const SizedBox(height: 12),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: preposition.text.of(dialect),
                    locale: latinSpeech,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: '  ${N.t(preposition.meaningKey)}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Text.rich(
              _example(preposition),
              locale: latinSpeech,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Text(
              N.t(preposition.translationKey(0)),
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  TextSpan _example(Preposition preposition) {
    final parts = preposition.sentences.first.of(dialect).split('_');
    return TextSpan(
      children: [
        TextSpan(text: parts.first),
        TextSpan(
          text: preposition.text.of(dialect),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        TextSpan(text: parts.last),
      ],
    );
  }
}
