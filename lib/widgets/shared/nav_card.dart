import 'package:material_ui/material_ui.dart';

/// The white rounded card that charts and guides put their content on.
class NavCard extends StatelessWidget {
  const NavCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(18, 16, 18, 16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(28),
      elevation: 1,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.2),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: padding,
        // The default spacing is too wide for tables and short examples.
        child: DefaultTextStyle.merge(
          style: const TextStyle(letterSpacing: 0),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}
