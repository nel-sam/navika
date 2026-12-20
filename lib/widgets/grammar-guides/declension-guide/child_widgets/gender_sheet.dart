import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/gender_guide_content.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// Explains how a noun's ending tells its gender, with the words of
/// [dialect].
Future<void> showGenderSheet({
  required BuildContext context,
  required DialectType dialect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _GenderSheet(dialect: dialect),
  );
}

class _GenderSheet extends StatelessWidget {
  const _GenderSheet({required this.dialect});

  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bodyStyle = TextStyle(
      fontSize: 16,
      height: 1.4,
      color: colors.onSurfaceVariant,
    );
    final boldStyle = TextStyle(
      fontWeight: FontWeight.w900,
      color: colors.onSurface,
    );

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(36)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.outline,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Semantics(
                header: true,
                child: Text(
                  N.t('genderGuideTitle'),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.6,
                    color: colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  children: guideMarkup(
                    N.t('genderGuideIntro'),
                    boldStyle: boldStyle,
                  ),
                ),
                style: bodyStyle,
              ),
              const SizedBox(height: 16),
              for (final content in GenderGuideContent.of(dialect)) ...[
                _GenderCard(content: content),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  children: guideMarkup(
                    N.t('genderGuideTip'),
                    boldStyle: boldStyle,
                  ),
                ),
                style: bodyStyle,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: colors.onPrimary,
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  child: Text(N.t('gotIt')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One gender: its usual ending, examples, and the exceptions.
class _GenderCard extends StatelessWidget {
  const _GenderCard({required this.content});

  final GenderGuideContent content;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final navColors = NavikaThemeColors.of(context);
    final accent = switch (content.gender) {
      Genders.Feminine => navColors.feminine,
      Genders.Masculine => navColors.masculine,
      _ => navColors.neuter,
    };
    final exceptionKey = content.exceptionKey;

    Widget sentence(String key) => Text.rich(
          TextSpan(
            children: guideMarkup(
              N.t(key),
              boldStyle: TextStyle(
                fontWeight: FontWeight.w900,
                color: colors.onSurface,
              ),
            ),
          ),
          style: TextStyle(
            fontSize: 16,
            height: 1.35,
            color: colors.onSurfaceVariant,
          ),
        );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(N.getGenderIcon(content.gender), color: accent, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  N.t(content.nameKey),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.3,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          sentence(content.ruleKey),
          for (final example in content.examples)
            _ExampleRow(example: example, accent: accent),
          if (exceptionKey != null) ...[
            Divider(height: 25, color: colors.outlineVariant),
            sentence(exceptionKey),
            for (final example in content.exceptions)
              _ExampleRow(example: example, accent: accent),
          ],
        ],
      ),
    );
  }
}

class _ExampleRow extends StatelessWidget {
  const _ExampleRow({required this.example, required this.accent});

  final GenderExample example;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text.rich(
              TextSpan(
                children: boldMarkup(
                  example.text,
                  boldStyle: TextStyle(color: accent),
                ),
              ),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                color: colors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Text(
              N.t(example.translationKey),
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 15, color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
