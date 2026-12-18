import 'package:material_ui/material_ui.dart';
import 'package:navika/widgets/shared/menu_arrow_circle.dart';

/// The white, tappable menu row with a "go" arrow on its right.
class MenuRowCard extends StatelessWidget {
  const MenuRowCard({
    super.key,
    required this.onTap,
    this.padding = const EdgeInsets.fromLTRB(22, 18, 16, 18),
    this.compact = false,
    required this.child,
  });

  final VoidCallback onTap;
  final EdgeInsetsGeometry padding;
  final Widget child;

  /// A plain chevron and a smaller corner, for short rows like the
  /// settings.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(compact ? 24 : 32),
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
              if (compact)
                Icon(Icons.chevron_right, color: colorScheme.onSurfaceVariant)
              else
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
