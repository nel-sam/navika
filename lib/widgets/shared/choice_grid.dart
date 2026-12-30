import 'package:material_ui/material_ui.dart';

/// Answer options in [columns] of the same width.
class ChoiceGrid extends StatelessWidget {
  const ChoiceGrid({
    super.key,
    required this.columns,
    required this.children,
    this.gap = 8,
  });

  final int columns;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: gap,
      children: [
        for (var start = 0; start < children.length; start += columns)
          Row(
            spacing: gap,
            children: [
              for (var index = start; index < start + columns; index++)
                Expanded(
                  child: index < children.length
                      ? children[index]
                      : const SizedBox.shrink(),
                ),
            ],
          ),
      ],
    );
  }
}
