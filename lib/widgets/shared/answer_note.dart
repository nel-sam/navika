import 'package:material_ui/material_ui.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';

/// A yellow note that explains an answer; [text] has its key words between
/// `**`. It scrolls itself into view when it appears.
class AnswerNote extends StatefulWidget {
  const AnswerNote({super.key, required this.text});

  final String text;

  @override
  State<AnswerNote> createState() => _AnswerNoteState();
}

class _AnswerNoteState extends State<AnswerNote> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 200),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = NavikaAnswerColors.of(context);
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: colors.note,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text.rich(
          TextSpan(
            children: boldMarkup(
              widget.text,
              boldStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          style: TextStyle(
            fontSize: 14,
            height: 1.4,
            letterSpacing: 0,
            fontWeight: FontWeight.w600,
            color: colors.onNote,
          ),
        ),
      ),
    );
  }
}
