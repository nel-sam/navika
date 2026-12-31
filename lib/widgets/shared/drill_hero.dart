import 'package:material_ui/material_ui.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/shared/nav_hero_card.dart';
import 'package:navika/widgets/shared/stitch_border.dart';
import 'package:nrs_flutter_lib/widgets/n_mastery_dashes.dart';

/// The dark word card of a drill: [child] and the mastery pills between two
/// stitched borders.
class DrillHero extends StatelessWidget {
  const DrillHero({
    super.key,
    required this.stitchColor,
    Color? masteryColor,
    required this.perfectCount,
    required this.child,
  }) : masteryColor = masteryColor ?? stitchColor;

  final Color stitchColor;
  final Color masteryColor;

  /// How often the question was answered perfectly.
  final int perfectCount;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onInverseSurface;
    const mastery = StudyStore.masteryThreshold;
    return NavHeroCard(
      child: Column(
        children: [
          StitchBorder(color: stitchColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: child,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                N.t('mastery'),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: textColor.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(width: 10),
              NMasteryDashes(
                completedCount: perfectCount.clamp(0, mastery),
                total: mastery,
                segmentWidth: 18,
                segmentHeight: 8,
                spacing: 4,
                filledColor: masteryColor,
                emptyColor: textColor.withValues(alpha: 0.25),
              ),
            ],
          ),
          StitchBorder(color: stitchColor, pointsDown: false),
        ],
      ),
    );
  }
}
