import 'package:material_ui/material_ui.dart';

/// A full-width rounded button that moves on to the next page: its label and
/// an arrow.
class NavPillButton extends StatelessWidget {
  const NavPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isPrimary = true,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;

  /// False for the softer look of a secondary choice.
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor:
              isPrimary ? colorScheme.primary : colorScheme.primaryContainer,
          foregroundColor: isPrimary
              ? colorScheme.onPrimary
              : colorScheme.onPrimaryContainer,
          minimumSize: const Size(0, 56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Text(label, textAlign: TextAlign.center)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, size: 22),
          ],
        ),
      ),
    );
  }
}
