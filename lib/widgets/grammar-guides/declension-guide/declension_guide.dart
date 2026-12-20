import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/lang_data/case_info.dart';
import 'package:navika/lang_data/declension_guide_content.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/nav_themes.dart';
import 'package:navika/utilities/bold_markup.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_example_card.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_hero.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_pronoun_card.dart';
import 'package:navika/widgets/grammar-guides/declension-guide/child_widgets/declension_table_card.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

/// One case at a time: what it is for, examples, its endings and its
/// pronouns. The chips and the buttons at the bottom move between cases.
class DeclensionGuide extends StatefulWidget {
  const DeclensionGuide({
    super.key,
    this.startingCase = Cases.Nom,
    required this.dialect,
  });

  final Cases startingCase;
  final DialectType dialect;

  @override
  State<DeclensionGuide> createState() => _DeclensionGuideState();
}

class _DeclensionGuideState extends State<DeclensionGuide> {
  static const _cases = DeclensionGuideContent.order;

  late int _index = _cases.contains(widget.startingCase)
      ? _cases.indexOf(widget.startingCase)
      : 0;
  final _scroll = ScrollController();
  final _chipKeys = [for (final _ in _cases) GlobalKey()];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _showChip(animate: false));
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _select(int index) {
    if (index == _index) return;
    setState(() => _index = index);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    WidgetsBinding.instance.addPostFrameCallback((_) => _showChip());
  }

  /// Scrolls the chip row so the selected case is in view.
  void _showChip({bool animate = true}) {
    final chip = _chipKeys[_index].currentContext;
    if (chip == null || !chip.mounted) return;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final duration = animate && !reduceMotion
        ? const Duration(milliseconds: 250)
        : Duration.zero;
    // Each call scrolls only when that edge of the chip is cut off.
    for (final policy in const [
      ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      ScrollPositionAlignmentPolicy.keepVisibleAtStart,
    ]) {
      Scrollable.ensureVisible(
        chip,
        alignmentPolicy: policy,
        duration: duration,
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final caseType = _cases[_index];
    final info = CaseInfo.of(caseType);
    final content = DeclensionGuideContent.of(caseType, widget.dialect);
    final colors = NavikaThemeColors.of(context);
    final accent = colors.caseColors(caseType).accent;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('declensionGuide')),
            ),
            SizedBox(
              height: 48,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    for (final (index, other) in _cases.indexed) ...[
                      if (index > 0) const SizedBox(width: 8),
                      _CaseChip(
                        key: _chipKeys[index],
                        info: CaseInfo.of(other),
                        selected: index == _index,
                        onPressed: () => _select(index),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DeclensionHero(
                      info: info,
                      dialect: widget.dialect,
                      intro: N.t(content.introKey),
                      accent: colors.heroCaseAccent(caseType),
                      videoUrl: content.videoUrl,
                    ),
                    _Heading(N.t('exampleSentences')),
                    DeclensionExampleCard(
                      examples: content.examples,
                      accent: accent,
                    ),
                    _Heading(N.t('declension')),
                    DeclensionTableCard(
                      table: content.table,
                      dialect: widget.dialect,
                    ),
                    _Heading(N.t('guidePersonalPronouns')),
                    if (content.pronounNote != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text.rich(
                          TextSpan(
                            children: guideMarkup(
                              N.t(content.pronounNote!),
                              boldStyle:
                                  const TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.4,
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    DeclensionPronounCard(
                      pronouns: content.pronouns,
                      accent: accent,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: _index > 0
                        ? _PagerButton(
                            label: N.t('previous'),
                            caseName: CaseInfo.of(_cases[_index - 1]).name,
                            isNext: false,
                            onPressed: () => _select(_index - 1),
                          )
                        : const SizedBox.shrink(),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _index < _cases.length - 1
                        ? _PagerButton(
                            label: N.t('next'),
                            caseName: CaseInfo.of(_cases[_index + 1]).name,
                            isNext: true,
                            onPressed: () => _select(_index + 1),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 28, 4, 12),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class _CaseChip extends StatelessWidget {
  const _CaseChip({
    super.key,
    required this.info,
    required this.selected,
    required this.onPressed,
  });

  final CaseInfo info;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? colorScheme.inverseSurface
            : colorScheme.surfaceContainerLow,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected
                ? colorScheme.inverseSurface
                : colorScheme.outlineVariant,
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 16, 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  info.smallMotifAsset,
                  width: 24,
                  height: 24,
                  excludeFromSemantics: true,
                ),
                const SizedBox(width: 8),
                Text(
                  info.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: selected
                        ? colorScheme.onInverseSurface
                        : colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Previous" or "Next" over the name of the case it goes to.
class _PagerButton extends StatelessWidget {
  const _PagerButton({
    required this.label,
    required this.caseName,
    required this.isNext,
    required this.onPressed,
  });

  final String label;
  final String caseName;
  final bool isNext;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final background =
        isNext ? colorScheme.primary : colorScheme.primaryContainer;
    final foreground =
        isNext ? colorScheme.onPrimary : colorScheme.onPrimaryContainer;
    final alignment =
        isNext ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final icon = Icon(
      isNext ? Icons.arrow_forward : Icons.arrow_back,
      color: foreground,
      size: 22,
    );

    return Semantics(
      button: true,
      label: '$label: $caseName',
      excludeSemantics: true,
      child: Material(
        color: background,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            height: 62,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  if (!isNext) ...[icon, const SizedBox(width: 10)],
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: alignment,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            label.toUpperCase(),
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.8,
                              color: foreground.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            caseName,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: foreground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isNext) ...[const SizedBox(width: 10), icon],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
