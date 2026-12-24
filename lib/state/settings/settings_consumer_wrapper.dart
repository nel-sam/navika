import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';

class SettingsConsumerWrapper extends StatelessWidget {
  final Widget Function(Settings) getChildWidget;

  const SettingsConsumerWrapper({
    Key? key,
    required this.getChildWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ChangeNotifierProvider<SettingsNotifier>(
        create: (context) => SettingsNotifier(),
        child: Consumer<SettingsNotifier>(
          // Buying Pro unlocks the premium content on screens already open.
          builder: (context, model, child) => ListenableBuilder(
            listenable: NProNotifier.instance ?? model,
            builder: (context, _) => FutureBuilder(
              future: model.getAllSettings(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return getChildWidget(snapshot.data as Settings);
                } else {
                  return NSpinner();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
