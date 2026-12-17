import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/grammar-guides/number_guide/counting_tab.dart';
import 'package:navika/widgets/grammar-guides/number_guide/numbers_tab.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';

enum NumberGuideTab { numbers, counting }

/// How the numbers are built, and what they do to the noun they count.
class NumberGuide extends StatefulWidget {
  const NumberGuide({
    super.key,
    required this.dialect,
    this.initialTab = NumberGuideTab.numbers,
  });

  final DialectType dialect;
  final NumberGuideTab initialTab;

  @override
  State<NumberGuide> createState() => _NumberGuideState();
}

class _NumberGuideState extends State<NumberGuide> {
  late NumberGuideTab _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NavPageHeader(title: N.t('numberGuide')),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: _Tabs(
                selected: _tab,
                onSelected: (tab) => setState(() => _tab = tab),
              ),
            ),
            Expanded(
              // Keeps each tab's scroll position and open sections.
              child: IndexedStack(
                index: _tab.index,
                children: [
                  NumbersTab(dialect: widget.dialect),
                  CountingTab(dialect: widget.dialect),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.selected, required this.onSelected});

  final NumberGuideTab selected;
  final ValueChanged<NumberGuideTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          for (final tab in NumberGuideTab.values)
            Expanded(
              child: Semantics(
                selected: tab == selected,
                button: true,
                child: Material(
                  color: tab == selected
                      ? colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => onSelected(tab),
                    child: SizedBox(
                      height: 44,
                      child: Center(
                        child: Text(
                          N.t(tab.name),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: tab == selected
                                ? colorScheme.onPrimary
                                : colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
