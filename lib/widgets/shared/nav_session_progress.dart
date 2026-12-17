import 'package:material_ui/material_ui.dart';

/// One segment per question of the session, filled up to the one on screen,
/// then "[current] / [total]".
class NavSessionProgress extends StatelessWidget {
  const NavSessionProgress({
    super.key,
    required this.currentIndex,
    required this.total,
    required this.color,
  });

  /// 0-based index of the question on screen.
  final int currentIndex;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              for (var index = 0; index < total; index++)
                Expanded(
                  child: Container(
                    height: 8,
                    margin: EdgeInsets.only(right: index == total - 1 ? 0 : 4),
                    decoration: BoxDecoration(
                      color: index <= currentIndex
                          ? color
                          : colorScheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${currentIndex + 1} / $total',
          style: TextStyle(
            fontSize: 14,
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
