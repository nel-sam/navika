import 'package:material_ui/material_ui.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/models/verb.dart';
import 'package:navika/state/verbs/verb_drill_item.dart';
import 'package:navika/utilities/cyrillic_script.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_chart.dart';
import 'package:navika/widgets/shared/nav_page_header.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_search_page.dart';

/// Every verb of [dialect] in alphabetical order, with a search by verb, in
/// either script, or meaning. Each opens its chart.
class VerbReferencePage extends StatelessWidget {
  const VerbReferencePage({super.key, required this.dialect});

  final DialectType dialect;

  @override
  Widget build(BuildContext context) {
    final verbs = [
      // Every tense drills the same verbs.
      for (final item
          in verbDrillPool(tense: VerbTenses.Present, dialect: dialect))
        item.verb,
    ]..sort(
        (a, b) => plainSearchText(a.infinitive)
            .compareTo(plainSearchText(b.infinitive)),
      );
    return NReferenceSearchPage(
      header: NavPageHeader(title: N.t('verbCharts')),
      searchHint: N.t('searchVerbs'),
      noResultsText: N.t('noVerbsFound'),
      entries: [for (final verb in verbs) _entry(context, verb)],
    );
  }

  NReferenceEntry _entry(BuildContext context, Verb verb) {
    final meaning = verb.getTranslation(context).toString().toLowerCase();
    return NReferenceEntry(
      title: verb.infinitive,
      label: meaning,
      searchTerms: [verb.infinitive, toCyrillic(verb.infinitive), meaning],
      page: (_) => VerbChart(verb: verb, dialect: dialect),
    );
  }
}
