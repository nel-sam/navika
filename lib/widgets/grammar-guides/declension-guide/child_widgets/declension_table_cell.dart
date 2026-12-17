import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/constants.dart';
import 'package:nrs_flutter_lib/widgets/n_text_multi.dart';

class DeclensionTableCell extends StatelessWidget {
  final List<TextSpan> children;
  final bool highlightItem;
  final bool isEqualItem;

  /// Border color when [isEqualItem]. Defaults to the theme's equal item color.
  final Color? equalItemColor;

  const DeclensionTableCell({
    Key? key,
    required this.children,
    this.highlightItem = false,
    this.isEqualItem = false,
    this.equalItemColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double height = 50;
    const double borderRadius = 5;
    const double borderWidth = 1;
    final equalItemColor =
        this.equalItemColor ?? NavikaThemeColors.of(context).equalItem;

    return Padding(
      padding: const EdgeInsets.all(1),
      child: Container(
        width: TABLE_CELL_WIDTH,
        height: height,
        decoration: isEqualItem
            ? BoxDecoration(
                border: Border.all(width: borderWidth, color: equalItemColor),
                borderRadius: BorderRadius.circular(borderRadius),
              )
            : null,
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            decoration: highlightItem
                ? BoxDecoration(
                    border: Border.all(
                        width: borderWidth,
                        color: Theme.of(context).colorScheme.primary),
                    borderRadius: BorderRadius.circular(borderRadius),
                  )
                : null,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Center(
                child: NTextMulti(
                  children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
