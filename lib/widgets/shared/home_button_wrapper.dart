import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_home_button.dart';

class HomeButtonWrapper extends StatelessWidget {
  final bool isActive;

  const HomeButtonWrapper({
    Key? key,
    this.isActive = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final text = N.t('home');
    return NHomeButton(
      homeLabel: text,
      isActive: isActive,
    );
  }
}
