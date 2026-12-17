import 'package:shared_preferences/shared_preferences.dart';

/// The exercise header toggles: English translations and Cyrillic script.
/// Saved, so every exercise opens the way the user last left them.
class ExerciseDisplaySettings {
  const ExerciseDisplaySettings({
    this.showTranslations = true,
    this.showCyrillic = false,
  });

  static const _showTranslationsKey = 'exerciseShowTranslations';
  static const _showCyrillicKey = 'exerciseShowCyrillic';

  final bool showTranslations;
  final bool showCyrillic;

  static Future<ExerciseDisplaySettings> load() async {
    final preferences = await SharedPreferences.getInstance();
    return ExerciseDisplaySettings(
      showTranslations: preferences.getBool(_showTranslationsKey) ?? true,
      showCyrillic: preferences.getBool(_showCyrillicKey) ?? false,
    );
  }

  /// Saves both values; false if the platform didn't store them.
  Future<bool> save() async {
    final preferences = await SharedPreferences.getInstance();
    final savedTranslations =
        await preferences.setBool(_showTranslationsKey, showTranslations);
    final savedCyrillic =
        await preferences.setBool(_showCyrillicKey, showCyrillic);
    return savedTranslations && savedCyrillic;
  }

  ExerciseDisplaySettings copyWith({
    bool? showTranslations,
    bool? showCyrillic,
  }) =>
      ExerciseDisplaySettings(
        showTranslations: showTranslations ?? this.showTranslations,
        showCyrillic: showCyrillic ?? this.showCyrillic,
      );
}
