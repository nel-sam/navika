import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';

/// Shows [NCoachTipSheet] with the navika coach and labels. Exercises supply
/// what the tip says, the examples to show, if any, and a link when a chart is
/// about the question on screen. General guides open from the button row.
Future<void> showNavCoachTipSheet({
  required BuildContext context,
  required String title,
  required String description,
  String examplesTitle = '',
  List<NCoachTipExample> examples = const [],
  String? linkText,
  WidgetBuilder? linkDestination,
}) {
  return showCoachTipSheet(
    context: context,
    coachLabel: N.t('coachTip'),
    avatarIcon: Icons.info_outline,
    title: title,
    description: description,
    examplesTitle: examplesTitle,
    examples: examples,
    linkText: linkText,
    linkDestination: linkDestination,
    dismissText: N.t('gotIt'),
  );
}
