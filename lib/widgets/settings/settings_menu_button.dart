import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/constants.dart';
import 'package:nrs_flutter_lib/widgets/n_action_arrow.dart';

class SettingsMenuButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget Function(BuildContext) redirectMethod;

  SettingsMenuButton({
    Key? key,
    required this.redirectMethod,
    required this.title,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.primary,
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: FONT_SIZE, bottom: FONT_SIZE),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: FONT_SIZE / 2),
                  child: Icon(icon),
                ),
                Text(title)
              ],
            ),
            NActionArrow()
          ],
        ),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: redirectMethod),
        );
      },
    );
  }
}
