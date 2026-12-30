import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_tap_to_answer.dart';

/// The layout of every drill: a header, the scrolling question, and the pinned
/// button row with the chart button.
///
/// While the keyboard is open the chart button gives its room to Hint and
/// Next, and on a short screen the header gives its room to the question. Tapping outside the
/// answer closes the keyboard and brings them back.
class ExerciseScaffold extends StatefulWidget {
  const ExerciseScaffold({
    super.key,
    required this.header,
    required this.bodyBuilder,
    this.chartButton,
    required this.actionsBuilder,
  });

  final Widget header;

  /// Builds the question; `typing` asks for a compact one, so that what the
  /// learner answers stays on screen with the input.
  final Widget Function(BuildContext context, bool typing) bodyBuilder;

  final Widget? chartButton;

  /// Builds the button row around the chart button, which is null when there
  /// is none to show.
  final Widget Function(Widget? chart) actionsBuilder;

  @override
  State<ExerciseScaffold> createState() => _ExerciseScaffoldState();
}

class _ExerciseScaffoldState extends State<ExerciseScaffold> {
  /// With less height than this above the keyboard, the header is hidden.
  static const _minHeightForHeader = 500.0;

  final _scroll = ScrollController();
  bool _typing = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    if (typing && !_typing) {
      // The question gets shorter, so an old scroll offset would hide its
      // top. The focused field still scrolls itself into view if it has to.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scroll.hasClients) _scroll.jumpTo(0);
      });
    }
    _typing = typing;
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final showHeader =
                  !_typing || constraints.maxHeight >= _minHeightForHeader;
              return Column(
                children: [
                  if (showHeader) widget.header,
                  Expanded(
                    // Keeps the input's focus when the header comes and goes.
                    key: const ValueKey('question'),
                    child: SingleChildScrollView(
                      controller: _scroll,
                      padding: EdgeInsets.fromLTRB(
                        24,
                        showHeader ? 0 : 8,
                        24,
                        12,
                      ),
                      // A tap anywhere on the question starts the answer.
                      child: NTapToAnswer(
                        child: widget.bodyBuilder(context, _typing),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                    child: widget
                        .actionsBuilder(_typing ? null : widget.chartButton),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
