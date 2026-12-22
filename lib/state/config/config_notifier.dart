import 'package:flutter/foundation.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/config/config_state.dart';
import 'package:navika/state/study/study_tuning.dart';

class ConfigNotifier extends ChangeNotifier {
  ConfigNotifier({ConfigService? configService})
      : _configService = configService ?? ConfigService();

  final ConfigService _configService;
  ConfigState _state = const ConfigState();

  ConfigState get state => _state;

  /// Starts at launch without blocking it; the study tuning applies to
  /// sessions started after it arrives.
  Future<void> load() async {
    try {
      final config = await _configService.getConfig();
      _state = ConfigState(config: config, isLoaded: true);
    } on ConfigServiceException catch (error) {
      _setFallback(error.message);
    } on FormatException catch (error) {
      _setFallback(error.message);
    }

    // For sessions started from now on; null goes back to the local tuning.
    useStudyMix(_state.config.studyMix);
    notifyListeners();
  }

  void _setFallback(String message) {
    debugPrint('Config load failed; using defaults: $message');
    _state = ConfigState(
      config: Config(enableAuth: _state.config.enableAuth),
      isLoaded: true,
      loadError: message,
    );
  }

  @override
  void dispose() {
    _configService.dispose();
    super.dispose();
  }
}
