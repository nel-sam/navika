import 'package:material_ui/material_ui.dart';

/// The round ⓘ button in an exercise header, sized and outlined like the
/// header toggles beside it. Opens the exercise's coach tip.
class ExerciseHeaderInfoButton extends StatelessWidget {
  const ExerciseHeaderInfoButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
  });

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: Colors.transparent,
          shape: CircleBorder(
            side: BorderSide(color: colorScheme.primary, width: 1.5),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Icon(
                Icons.info_outline,
                size: 22,
                color: colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
