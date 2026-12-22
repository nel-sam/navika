import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:navika/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/study_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:nrs_flutter_lib/study/study_progress.dart'
    show ItemProgress, StudyResult, StudyStatus;

/// Saved practice progress for every drilled item: case sentences, verbs,
/// Cyrillic sentences and numbers. Items are identified by string keys, see
/// `CaseDrillItem.studyKey` and `VerbDrillItem.studyKey`.
class StudyStore extends ChangeNotifier {
  StudyStore._(this._preferences, this._book);

  /// Perfect completions that master an item.
  static const masteryThreshold = 3;

  static const _completionCountsKey = 'studyCompletionCounts';
  static const _historyKey = 'studyHistory';

  /// Items shown by older versions, which counted as being learned.
  static const _seenItemsKey = 'studySeenItems';

  final SharedPreferences _preferences;
  final StudyProgressBook _book;

  static Future<StudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    return StudyStore._(
      preferences,
      StudyProgressBook(
        perfectCounts: StudyProgressBook.decodeCounts(
          preferences.getString(_completionCountsKey),
        ),
        legacyLearning:
            (preferences.getStringList(_seenItemsKey) ?? const []).toSet(),
        history: StudyProgressBook.decodeHistory(
          preferences.getString(_historyKey),
        ),
      ),
    );
  }

  ItemProgress progressOf(String key) => _book.progressOf(key);

  int completedPracticeCount(String key) => _book.perfectCount(key);

  StudyStatus statusFor(String key) => _book.statusFor(key);

  int masteredCount(Iterable<String> keys) =>
      keys.where((key) => statusFor(key) == StudyStatus.mastered).length;

  /// Saves one practice of [key] and returns its progress after it.
  Future<ItemProgress> recordResult(
    String key,
    StudyResult result, {
    StudyMix? mix,
    DateTime? at,
  }) async {
    final next = progressOf(key).record(
      result,
      at ?? DateTime.now(),
      rustiness: (mix ?? defaultStudyMix).rustiness,
    );
    final saved = _book.encodeWith(key, next);
    if (!await _preferences.setString(_completionCountsKey, saved.counts) ||
        !await _preferences.setString(_historyKey, saved.history)) {
      throw Exception('Could not save practice progress.');
    }
    _book.put(key, next);
    notifyListeners();
    return next;
  }

  /// One session from [items], given in bank order. Mixed by progress and
  /// capped at the mix's size, unless [explicit]: then every item comes, in
  /// rounds shaped like sessions.
  List<T> session<T>(
    List<T> items,
    String Function(T item) keyOf, {
    StudyMix? mix,
    bool explicit = false,
    Random? random,
    DateTime? now,
  }) {
    final selector = StudySelector(
      mix: mix ?? defaultStudyMix,
      random: random,
      now: now,
    );
    ItemProgress progress(T item) => progressOf(keyOf(item));
    return explicit
        ? selector.explicit(items, progress)
        : selector.session(items, progress);
  }
}
