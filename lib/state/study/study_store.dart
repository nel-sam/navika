import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:navika/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/study_selector.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync.dart';
import 'package:nrs_flutter_lib/study/sync/study_book.dart';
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

  /// Where the progress is saved, and its name on the API. Items shown by
  /// older versions counted as being learned.
  static final book = StudyBook(
    id: 'study',
    countsKey: 'studyCompletionCounts',
    historyKey: 'studyHistory',
    legacyLearningKey: 'studySeenItems',
    rustiness: () => defaultStudyMix.rustiness,
  );

  final SharedPreferences _preferences;
  final StudyProgressBook _book;

  static Future<StudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    return StudyStore._(preferences, book.read(preferences));
  }

  ItemProgress progressOf(String key) => _book.progressOf(key);

  int completedPracticeCount(String key) => _book.perfectCount(key);

  StudyStatus statusFor(String key) => _book.statusFor(key);

  int masteredCount(Iterable<String> keys) =>
      keys.where((key) => statusFor(key) == StudyStatus.mastered).length;

  /// Saves one practice of [key], with the result of each tested ability in
  /// it, and returns its progress after it.
  Future<ItemProgress> recordResult(
    String key,
    StudyResult result, {
    Map<String, StudyResult> abilities = const {},
    StudyMix? mix,
    DateTime? at,
  }) async {
    final when = at ?? DateTime.now();
    final next = progressOf(key).record(
      result,
      when,
      rustiness: (mix ?? defaultStudyMix).rustiness,
    );
    final saved = _book.encodeWith(key, next);
    if (!await _preferences.setString(book.countsKey, saved.counts) ||
        !await _preferences.setString(book.historyKey, saved.history)) {
      throw Exception('Could not save practice progress.');
    }
    _book.put(key, next);
    await NStudySync.instance?.record(
      book.id,
      key,
      result,
      when,
      abilities: abilities,
    );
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
