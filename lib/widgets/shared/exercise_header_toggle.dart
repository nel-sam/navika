import 'package:material_ui/material_ui.dart';

/// A round on/off button in an exercise header, e.g. "EN" for translations.
class ExerciseHeaderToggle extends StatelessWidget {
  const ExerciseHeaderToggle({
    super.key,
    required this.label,
    required this.tooltip,
    required this.isSelected,
    required this.onPressed,
  });

  final String label;
  final String tooltip;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        toggled: isSelected,
        button: true,
        child: Material(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          shape: CircleBorder(
            side: BorderSide(color: colorScheme.primary, width: 1.5),
          ),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? colorScheme.onPrimary
                        : colorScheme.primary,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
