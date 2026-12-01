import 'package:flutter_test/flutter_test.dart';
import 'package:nour_english/data_assess.dart';

// Each band has 5 questions. A band passes with >= 3 of 5. The level is the
// last band passed in sequence; the first failed band stops the walk.
List<bool> bands(List<int> correctPerBand) => [
      for (final n in correctPerBand)
        for (var i = 0; i < 5; i++) i < n,
    ];

void main() {
  test('all wrong gives A1 (no band below A1)', () {
    expect(levelFromAnswers(bands([0, 0, 0, 0, 0, 0])), 'A1');
  });
  test('all correct gives C2', () {
    expect(levelFromAnswers(bands([5, 5, 5, 5, 5, 5])), 'C2');
  });
  test('exactly 3/5 passes a band, 2/5 does not', () {
    expect(levelFromAnswers(bands([3, 2, 0, 0, 0, 0])), 'A1');
    expect(levelFromAnswers(bands([3, 3, 2, 5, 5, 5])), 'A2');
    expect(levelFromAnswers(bands([3, 3, 3, 3, 3, 3])), 'C2');
  });
  test('a pass after a failed band is ignored', () {
    expect(levelFromAnswers(bands([5, 1, 5, 5, 5, 5])), 'A1');
    expect(levelFromAnswers(bands([5, 5, 5, 2, 5, 5])), 'B1');
  });
  test('short answer list stops at the last complete band', () {
    expect(levelFromAnswers(<bool>[]), 'A1');
    expect(levelFromAnswers([true, true, true, true]), 'A1');
    expect(levelFromAnswers(bands([5, 5]) + [true, true]), 'A2');
  });
  test('assessment bands match the question order', () {
    expect(assessmentQs.length, 30);
    expect(kBands, ['A1', 'A2', 'B1', 'B2', 'C1', 'C2']);
  });
}
