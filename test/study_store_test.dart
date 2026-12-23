import 'package:flutter_test/flutter_test.dart';
import 'package:navika/state/study/study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the sync reads and restores the same saved progress', () async {
    final preferences = await SharedPreferences.getInstance();
    final store = await StudyStore.load();
    await store.recordResult('a', StudyResult.hinted);
    expect(StudyStore.book.read(preferences).items['a']?.recentResults,
        [StudyResult.hinted]);

    await StudyStore.book.write(preferences, {
      'b': ItemProgress.none.record(StudyResult.perfect, DateTime.utc(2026)),
    });
    final restored = await StudyStore.load();
    expect(restored.completedPracticeCount('b'), 1);
    expect(restored.completedPracticeCount('a'), 0);
  });
}
