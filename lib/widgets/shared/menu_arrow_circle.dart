import 'package:material_ui/material_ui.dart';

/// The round "go" arrow on the right of menu cards and rows.
class MenuArrowCircle extends StatelessWidget {
  const MenuArrowCircle({
    super.key,
    required this.size,
    required this.backgroundColor,
    required this.iconColor,
  });

  final double size;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Icon(Icons.arrow_forward, color: iconColor, size: size * 0.45),
    );
  }
}
