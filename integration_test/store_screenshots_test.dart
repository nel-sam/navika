import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:integration_test/integration_test.dart';
import 'package:navika/lang_data/coach/coach_question_bank.dart';
import 'package:navika/lang_data/preposition_bank.dart';
import 'package:navika/main.dart';
import 'package:navika/models/enums.dart';
import 'package:navika/services/config_service.dart';
import 'package:navika/state/cases/answer_format.dart';
import 'package:navika/widgets/coach/coach.dart';
import 'package:navika/widgets/exercises/case_drill/case_drill.dart';
import 'package:navika/widgets/exercises/cyrillic/cyrillic_drill.dart';
import 'package:navika/widgets/exercises/prepositions/preposition_drill.dart';
import 'package:nrs_flutter_lib/coach/n_coach_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/app.dart';
import 'support/store_screenshots.dart';

class _NoApiConfig extends ConfigService {
  @override
  Future<Config> getConfig() async => const Config(enableAuth: false);
}

const _feedback = '''
Great work on the present tense! Focus on these next:

1. The accusative after movement
Going somewhere takes the accusative, being there the locative.
Idem u školu. Sada sam u školi.

2. Feminine nouns
In the accusative, -a becomes -u: voda, vodu.
Pijem vodu svako jutro.''';

/// Feedback like the API's, without calling it.
final _coachApi = MockClient(
  (_) async => http.Response.bytes(
    utf8.encode(jsonEncode({'feedback': _feedback})),
    200,
  ),
);

/// The same question every time, so the level check has seven of them.
Coach _coach() => Coach(
      dialect: DialectType.Croatia,
      questions: List.filled(
        7,
        coachQuestionBank
            .firstWhere((question) => question.id == 'q004')
            .of(DialectType.Croatia),
      ),
      service: NCoachService(app: 'navika', client: _coachApi),
    );

/// The images for the App Store and Google Play. Run it with
/// store_screenshots.sh in the langapps folder. Every new feature gets a
/// screen here, with a new name.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    await preferences.setBool(SettingsKeys.isFirstTime.toString(), false);
  });
  tearDown(() => CaseDrill.debugMethods = null);

  void screenshot(
    String name,
    Future<void> Function(WidgetTester tester) show,
  ) =>
      storeScreenshot(
        name,
        app: () => NavikaApp(showAds: false, configService: _NoApiConfig()),
        show: show,
      );

  screenshot('main_menu', (tester) async {});

  screenshot('coach_question', (tester) async {
    await openPage(tester, _coach());
    await tapAndSettle(tester, find.text('Next'));
    await tapAndSettle(tester, find.text('školu'));
  });

  screenshot('coach_feedback', (tester) async {
    await openPage(tester, _coach());
    await tapAndSettle(tester, find.text('Next'));
    final right = coachQuestionBank
        .firstWhere((question) => question.id == 'q004')
        .correctIndex;
    await finishCoach(tester, right: right, next: 'Next');
    await pumpUntilFound(tester, find.text('Your coach says'));
    expect(find.text('OUT OF 7'), findsOneWidget);
  });

  screenshot('case_choices', (tester) async {
    CaseDrill.debugMethods = {AnswerMethod.chooseWord};
    await openPage(
      tester,
      const CaseDrill(
        caseType: Cases.Aku,
        exerciseType: ExerciseTypes.case_nouns_and_adjectives,
        title: 'Akuzativ',
      ),
    );
  });

  screenshot('prepositions', (tester) async {
    await openPage(tester, PrepositionDrill(level: prepositionLevels.first));
  });

  screenshot('cyrillic', (tester) async {
    await openPage(tester, const CyrillicDrill());
  });
}
