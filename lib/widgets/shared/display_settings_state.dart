import 'package:material_ui/material_ui.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/utilities/navika_helpers.dart';

/// Keeps a drill's display toggles, and saves them when they change.
mixin DisplaySettingsState<W extends StatefulWidget> on State<W> {
  ExerciseDisplaySettings get initialDisplay;

  late ExerciseDisplaySettings display = initialDisplay;

  Future<void> setDisplay(ExerciseDisplaySettings changed) async {
    setState(() => display = changed);
    var saved = false;
    try {
      saved = await changed.save();
    } on Exception {
      // Told below.
    }
    if (saved || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(N.t('settingsSaveError'))),
    );
  }
}
