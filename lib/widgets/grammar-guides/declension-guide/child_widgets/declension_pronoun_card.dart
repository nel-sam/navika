import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/nav_card.dart';

/// Each pronoun beside its example sentences, labeled short or long when it
/// has both forms.
class DeclensionPronounCard extends StatelessWidget {
  const DeclensionPronounCard({
    super.key,
    required this.pronouns,
    required this.accent,
  });

  final List<DeclensionPronoun> pronouns;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sentenceStyle = TextStyle(
      fontSize: 17,
      height: 1.3,
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
    );
    final formStyle = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w900,
      letterSpacing: 0.8,
      color: colorScheme.onSurfaceVariant,
    );

    return NavCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      child: Column(
        children: [
          for (final (index, pronoun) in pronouns.indexed)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: index == 0
                  ? null
                  : BoxDecoration(
                      border: Border(
                        top: BorderSide(color: colorScheme.outlineVariant),
                      ),
                    ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 78,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2, right: 8),
                      child: Text(
                        N.getPronounLabel(pronoun.pronoun, context),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final line in pronoun.lines)
                          Text.rich(
                            TextSpan(
                              children: [
                                if (line.form != null)
                                  TextSpan(
                                    text: '${N.t(line.form!).toUpperCase()}  ',
                                    style: formStyle,
                                  ),
                                ...boldMarkup(
                                  line.text,
                                  boldStyle: TextStyle(
                                    color: accent,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            style: sentenceStyle,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
