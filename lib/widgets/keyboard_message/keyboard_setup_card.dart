import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// A button that opens a platform's instructions for adding a keyboard.
class KeyboardSetupCard extends StatelessWidget {
  const KeyboardSetupCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.uri,
  });

  final String title;
  final String subtitle;
  final Uri uri;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return OutlinedButton(
      onPressed: () => launchUrl(uri, mode: LaunchMode.externalApplication),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 68),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        side: BorderSide(color: colorScheme.outlineVariant, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        foregroundColor: colorScheme.onSurface,
        backgroundColor: colorScheme.surfaceContainerLow,
      ),
      child: Row(
        children: [
          Expanded(
            // Shrinks on a narrow phone instead of cutting the text.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.3,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.3,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.open_in_new, size: 18, color: colorScheme.primary),
        ],
      ),
    );
  }
}
