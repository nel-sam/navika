import 'package:material_ui/material_ui.dart';
import 'package:navika/constants.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/sbc_labels.dart';
import 'package:navika/widgets/exercises/verb_drill/verb_drill.dart';
import 'package:navika/models/verb.dart';
import 'package:nrs_flutter_lib/widgets/n_menu_button.dart';
import 'package:nrs_flutter_lib/widgets/n_menu_header.dart';

class VerbMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: N.navAppBar(
        context: context,
      ),
      body: SettingsConsumerWrapper(
        getChildWidget: (settings) => Center(
          child: Column(
            children: [
              NMenuHeader(
                icon: NavIcons.verbs,
                transLabel: N.t('verbs'),
                label: SbcLabels.verbs,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      NMenuButton(
                        destination: const VerbDrill(tense: VerbTenses.Present),
                        label: N.t('presentTense'),
                        transLabel: 'Sadašnje vrijeme',
                      ),
                      NMenuButton(
                        destination: const VerbDrill(tense: VerbTenses.PastPerfect),
                        label: N.t('pastTense'),
                        transLabel: 'Prošlo vrijeme',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      //persistentFooterButtons: [MenuFooter(activeIndex: 3)],
    );
  }
}
