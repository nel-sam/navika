import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/state/settings/settings_notifier.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

typedef DrillData = ({
  StudyStore store,
  Settings settings,
  ExerciseDisplaySettings display,
});

/// Loads what a drill needs before it can start, with a retry when that
/// fails.
class DrillLoader extends StatefulWidget {
  const DrillLoader({super.key, this.store, required this.builder});

  /// The menu's store, so its mastery counts update; loaded when null.
  final StudyStore? store;
  final Widget Function(DrillData data) builder;

  @override
  State<DrillLoader> createState() => _DrillLoaderState();
}

class _DrillLoaderState extends State<DrillLoader> {
  late Future<DrillData> _loading = _load();

  Future<DrillData> _load() async {
    final store = widget.store ?? await StudyStore.load();
    final settings = await SettingsNotifier().getAllSettings();
    final display = await ExerciseDisplaySettings.load();
    return (store: store, settings: settings, display: display);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DrillData>(
      future: _loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        N.t('progressLoadError'),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => setState(() => _loading = _load()),
                        child: Text(N.t('retry')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        final data = snapshot.data;
        if (data == null) {
          return const Scaffold(body: Center(child: NSpinner()));
        }
        return widget.builder(data);
      },
    );
  }
}
