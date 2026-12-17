import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/menu_arrow_circle.dart';

/// The white, tappable menu row with a "go" arrow on its right.
class MenuRowCard extends StatelessWidget {
  const MenuRowCard({
    super.key,
    required this.onTap,
    this.padding = const EdgeInsets.fromLTRB(22, 18, 16, 18),
    required this.child,
  });

  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(32),
      elevation: 1,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.2),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: padding,
          child: Row(
            children: [
              Expanded(child: child),
              const SizedBox(width: 14),
              MenuArrowCircle(
                size: 48,
                backgroundColor: colorScheme.primaryContainer,
                iconColor: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
