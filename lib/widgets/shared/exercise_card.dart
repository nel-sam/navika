import 'package:material_ui/material_ui.dart';

/// The white card a question is answered on: an [instruction] line, or the
/// feedback that replaces it, above [children].
class ExerciseCard extends StatelessWidget {
  const ExerciseCard({
    super.key,
    this.instruction,
    this.typing = false,
    required this.children,
  });

  /// Left out while typing, to fit above the keyboard.
  final String? instruction;
  final bool typing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final instruction = this.instruction;
    return Container(
      width: double.infinity,
      padding: typing
          ? const EdgeInsets.fromLTRB(16, 12, 16, 14)
          : const EdgeInsets.fromLTRB(16, 16, 16, 18),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          if (instruction != null && !typing) ...[
            SizedBox(
              width: double.infinity,
              child: Semantics(
                liveRegion: true,
                child: Text(
                  instruction,
                  style: TextStyle(
                    fontSize: 14,
                    letterSpacing: 0,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          ...children,
        ],
      ),
    );
  }
}
