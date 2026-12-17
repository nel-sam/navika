import 'package:material_ui/material_ui.dart';
import 'package:navika/models/settings.dart';
import 'package:navika/state/settings/settings_consumer_wrapper.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';

/// Loads the study progress and settings for a menu, and rebuilds it when
/// either changes. Offers a retry when the progress can't be read.
class StudyStoreBuilder extends StatefulWidget {
  const StudyStoreBuilder({super.key, required this.builder});

  final Widget Function(Settings settings, StudyStore store) builder;

  @override
  State<StudyStoreBuilder> createState() => _StudyStoreBuilderState();
}

class _StudyStoreBuilderState extends State<StudyStoreBuilder> {
  late Future<StudyStore> _storeFuture = StudyStore.load();

  @override
  Widget build(BuildContext context) {
    return SettingsConsumerWrapper(
      getChildWidget: (settings) => FutureBuilder<StudyStore>(
        future: _storeFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      N.t('progressLoadError'),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () =>
                          setState(() => _storeFuture = StudyStore.load()),
                      child: Text(N.t('retry')),
                    ),
                  ],
                ),
              ),
            );
          }
          final store = snapshot.data;
          if (store == null) return const Center(child: NSpinner());
          return ListenableBuilder(
            listenable: store,
            builder: (context, _) => widget.builder(settings, store),
          );
        },
      ),
    );
  }
}
