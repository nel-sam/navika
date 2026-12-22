import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_chart_button.dart';

/// [NChartButton] opening [chart] on top of the current screen.
class NavChartButton extends StatelessWidget {
  const NavChartButton({
    super.key,
    required this.text,
    required this.chart,
  });

  final String text;

  /// Builds the chart page when the button is pressed, so it can read the
  /// exercise's current state at that moment.
  final WidgetBuilder chart;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NChartButton(
      text: text,
      icon: Icons.format_list_bulleted,
      backgroundColor: colorScheme.primaryContainer,
      foregroundColor: colorScheme.onPrimaryContainer,
      ringColor: colorScheme.brightness == Brightness.dark
          ? colorScheme.surfaceContainerLow
          : colorScheme.surfaceContainerLowest,
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: chart),
      ),
    );
  }
}
