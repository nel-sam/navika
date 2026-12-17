import 'package:material_ui/material_ui.dart';

/// The app's page header: a back arrow and a bold, left-aligned title, with
/// optional widgets after the title.
class NavPageHeader extends StatelessWidget {
  const NavPageHeader({
    super.key,
    required this.title,
    this.trailing = const [],
  });

  final String title;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          color: colorScheme.onSurface,
        ),
        const SizedBox(width: 8),
        Expanded(
          // Shrinks a long title beside three buttons instead of cutting it.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              title,
              maxLines: 1,
              style: TextStyle(
                fontSize: 24,
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ),
        for (final widget in trailing) ...[const SizedBox(width: 8), widget],
      ],
    );
  }
}
