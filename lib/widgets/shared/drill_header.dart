import 'package:material_ui/material_ui.dart';
import 'package:navika/state/settings/exercise_display_settings.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/exercise_header_info_button.dart';
import 'package:navika/widgets/shared/exercise_header_toggle.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:navika/widgets/shared/nav_session_progress.dart';

/// The top of a drill: its title, the coach tip, the display toggles and the
/// session's progress.
class DrillHeader extends StatelessWidget {
  const DrillHeader({
    super.key,
    required this.title,
    required this.onInfo,
    required this.display,
    required this.onDisplayChanged,
    this.hasScriptToggle = true,
    required this.currentIndex,
    required this.total,
    required this.progressColor,
  });

  final String title;
  final VoidCallback onInfo;
  final ExerciseDisplaySettings display;
  final ValueChanged<ExerciseDisplaySettings> onDisplayChanged;

  /// False where both scripts are on screen anyway.
  final bool hasScriptToggle;
  final int currentIndex;
  final int total;
  final Color progressColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 4),
          child: NavPageHeader(
            title: title,
            trailing: [
              ExerciseHeaderInfoButton(
                tooltip: N.t('coachTip'),
                onPressed: onInfo,
              ),
              ExerciseHeaderToggle(
                label: 'EN',
                tooltip: N.t('translation'),
                isSelected: display.showTranslations,
                onPressed: () => onDisplayChanged(
                  display.copyWith(
                    showTranslations: !display.showTranslations,
                  ),
                ),
              ),
              if (hasScriptToggle)
                ExerciseHeaderToggle(
                  label: 'Ћ',
                  tooltip: N.t('cyrillicScript'),
                  isSelected: display.showCyrillic,
                  onPressed: () => onDisplayChanged(
                    display.copyWith(showCyrillic: !display.showCyrillic),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 14),
          child: NavSessionProgress(
            currentIndex: currentIndex,
            total: total,
            color: progressColor,
          ),
        ),
      ],
    );
  }
}
