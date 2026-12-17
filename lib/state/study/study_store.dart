import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum StudyStatus { newItem, learning, mastered }

/// Saved practice progress for every drilled item: case sentences and verbs.
/// Items are identified by string keys, see `CaseDrillItem.studyKey` and
/// `VerbDrillItem.studyKey`.
class StudyStore extends ChangeNotifier {
  StudyStore._({
    required SharedPreferences preferences,
    required Map<String, int> completedPractices,
    required Set<String> seenItems,
  })  : _preferences = preferences,
        _completedPractices = completedPractices,
        _seenItems = seenItems;

  /// Perfect completions that master an item.
  static const masteryThreshold = 3;

  static const _completionCountsKey = 'studyCompletionCounts';
  static const _seenItemsKey = 'studySeenItems';

  final SharedPreferences _preferences;
  final Map<String, int> _completedPractices;
  final Set<String> _seenItems;

  static Future<StudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    final completedPractices = _decodeCompletionCounts(
      preferences.getString(_completionCountsKey),
    );
    return StudyStore._(
      preferences: preferences,
      completedPractices: completedPractices,
      seenItems: {
        ...(preferences.getStringList(_seenItemsKey) ?? const <String>[]),
        ...completedPractices.keys,
      },
    );
  }

  int completedPracticeCount(String key) => _completedPractices[key] ?? 0;

  StudyStatus statusFor(String key) {
    final count = completedPracticeCount(key);
    if (count >= masteryThreshold) return StudyStatus.mastered;
    if (count > 0 || _seenItems.contains(key)) return StudyStatus.learning;
    return StudyStatus.newItem;
  }

  int masteredCount(Iterable<String> keys) =>
      keys.where((key) => statusFor(key) == StudyStatus.mastered).length;

  Future<void> markSeen(String key) async {
    if (_seenItems.contains(key)) return;
    final nextSeen = {..._seenItems, key};
    if (!await _preferences.setStringList(_seenItemsKey, nextSeen.toList())) {
      throw Exception('Could not save seen progress.');
    }
    _seenItems.add(key);
    notifyListeners();
  }

  /// Adds one perfect completion and returns the new count.
  Future<int> recordCompletedPractice(String key) async {
    final currentCount = completedPracticeCount(key);
    if (currentCount >= masteryThreshold) return masteryThreshold;

    final nextCount = currentCount + 1;
    final nextCounts = Map<String, int>.of(_completedPractices)
      ..[key] = nextCount;
    if (!await _preferences.setString(
      _completionCountsKey,
      jsonEncode(nextCounts),
    )) {
      throw Exception('Could not save completion progress.');
    }
    _completedPractices[key] = nextCount;
    notifyListeners();
    return nextCount;
  }

  /// Up to [size] of [items] for one session: items being learned first,
  /// then new ones in their given order, then mastered ones to keep them
  /// fresh. Shuffled, so the order differs from one session to the next.
  List<T> session<T>(
    List<T> items,
    String Function(T item) keyOf, {
    int size = 12,
    Random? random,
  }) {
    final rng = random ?? Random();
    List<T> withStatus(StudyStatus status) =>
        items.where((item) => statusFor(keyOf(item)) == status).toList();

    return [
      ...withStatus(StudyStatus.learning)..shuffle(rng),
      ...withStatus(StudyStatus.newItem),
      ...withStatus(StudyStatus.mastered)..shuffle(rng),
    ].take(size).toList()
      ..shuffle(rng);
  }

  static Map<String, int> _decodeCompletionCounts(String? saved) {
    if (saved == null) return {};
    final decoded = jsonDecode(saved);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Completion progress must be an object.');
    }
    return decoded.map((key, value) {
      if (value is! int || value < 0) {
        throw FormatException('Invalid completion count for "$key".');
      }
      return MapEntry(key, min(value, masteryThreshold));
    });
  }
}
