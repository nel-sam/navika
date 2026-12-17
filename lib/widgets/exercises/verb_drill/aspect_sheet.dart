import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:url_launcher/url_launcher.dart';

/// Explains perfective and imperfective verbs, and marks which of them
/// [verb] is.
Future<void> showAspectSheet({
  required BuildContext context,
  required String verb,
  required VerbPerfectiveTypes aspect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _AspectSheet(
      verb: verb,
      aspect: aspect,
      onVideoError: () {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(N.t('videoOpenError'))),
        );
      },
    ),
  );
}

class _AspectSheet extends StatelessWidget {
  const _AspectSheet({
    required this.verb,
    required this.aspect,
    required this.onVideoError,
  });

  final String verb;
  final VerbPerfectiveTypes aspect;

  /// Called once the sheet is closed, so the message isn't hidden behind it.
  final VoidCallback onVideoError;

  Future<void> _playVideo(BuildContext context) async {
    final navigator = Navigator.of(context);
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(RECOMMENDED_VIDEO_PRESENT_SIMPLE),
        mode: LaunchMode.externalApplication,
      );
    } on Exception {
      // Reported below, like a launch that returns false.
    }
    if (opened || !context.mounted) return;
    navigator.pop();
    onVideoError();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final ending = NavikaThemeColors.of(context).ending;
    const buttonText = TextStyle(fontSize: 18, fontWeight: FontWeight.w800);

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
              Text(
                N.t('aspectTitle'),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                N.t('aspectDesc'),
                style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              _AspectCard(
                title: N.t('perfective'),
                description: N.t('perfectiveDesc'),
                example: TextSpan(
                  children: [
                    TextSpan(text: 'u', style: TextStyle(color: ending)),
                    const TextSpan(text: 'radio sam'),
                  ],
                ),
                translation: N.t('perfectiveExample'),
                verb: aspect == VerbPerfectiveTypes.Perfective ? verb : null,
              ),
              const SizedBox(height: 10),
              _AspectCard(
                title: N.t('imperfective'),
                description: N.t('imperfectiveDesc'),
                example: const TextSpan(text: 'radio sam'),
                translation: N.t('imperfectiveExample'),
                verb: aspect == VerbPerfectiveTypes.Imperfective ? verb : null,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  SizedBox(
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: () => _playVideo(context),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(N.t('recommendedVideo')),
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.primaryContainer,
                        foregroundColor: colors.onPrimaryContainer,
                        textStyle: buttonText.copyWith(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: colors.onPrimary,
                          textStyle: buttonText,
                        ),
                        child: Text(N.t('gotIt')),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AspectCard extends StatelessWidget {
  const _AspectCard({
    required this.title,
    required this.description,
    required this.example,
    required this.translation,
    this.verb,
  });

  final String title;
  final String description;
  final TextSpan example;
  final String translation;

  /// The drill's verb, when it is of this type; outlines the card.
  final String? verb;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final verb = this.verb;
    final mutedStyle = TextStyle(fontSize: 16, color: colors.onSurfaceVariant);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: verb != null ? colors.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.3,
                    color: colors.onSurface,
                  ),
                ),
              ),
              if (verb != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    verb,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
            ],
          ),
          Text(description, style: mutedStyle),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  example,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(translation, style: mutedStyle),
            ],
          ),
        ],
      ),
    );
  }
}
