import 'package:flutter_test/flutter_test.dart';
import 'package:navika/utilities/navika_helpers.dart';

void main() {
  test('N.getBitiConjugation() returns correct conjugation', () async {
    expect(N.getBitiConjugation('ja'), 'sam');
    expect(N.getBitiConjugation('ti'), 'si');
    expect(N.getBitiConjugation('on'), 'je');
    expect(N.getBitiConjugation('ona'), 'je');
    expect(N.getBitiConjugation('ono'), 'je');
    expect(N.getBitiConjugation('mi'), 'smo');
    expect(N.getBitiConjugation('vi'), 'ste');
    expect(N.getBitiConjugation('oni'), 'su');
    expect(N.getBitiConjugation('one'), 'su');
  });

  // test('N.filterByExerciseType() correctly filters', () async {
  //   var combo = DativExercises(DialectType.Croatia).general.first;

  //   expect();
  // });
}
