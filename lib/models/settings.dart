import 'package:navika/models/enums.dart';

class Settings {
  bool isFirstTime;
  bool autoNextQuestion;

  /// Pro: the premium sentences and exercises. Set from the account, never
  /// saved.
  bool isPremium;
  DialectType dialectType;

  Settings(
      {this.isFirstTime = true,
      this.autoNextQuestion = true,
      this.isPremium = false,
      this.dialectType = DialectType.Bosnia});
}
