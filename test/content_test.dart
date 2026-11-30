import 'package:flutter_test/flutter_test.dart';
import 'package:nour_english/models.dart';
import 'package:nour_english/data_a.dart';
import 'package:nour_english/data_b.dart';
import 'package:nour_english/data_c.dart';
import 'package:nour_english/data_new.dart';
import 'package:nour_english/data_assess.dart';

void main() {
  final units = <Unit>[...unitsA, ...unitsB, ...unitsC, ...unitsNew];

  test('assessment has 12 questions with valid answers', () {
    expect(assessmentQs.length, 12);
    for (final q in assessmentQs) {
      expect(q.type, 'mcq');
      expect(q.choices.length, greaterThanOrEqualTo(2));
      expect(q.choices.contains(q.answer), isTrue,
          reason: '${q.id} answer not in choices');
    }
    // Band logic sanity.
    expect(levelFromAnswers(List.filled(12, true)), 'B2');
    expect(levelFromAnswers(List.filled(12, false)), 'A1');
    expect(levelFromAnswers([false, false, false, false, true, true, true, true, false, false, false, false]), 'B1');
  });

  test('all question ids are unique across the app', () {
    final ids = <String>[
      ...assessmentQs.map((q) => q.id),
      for (final u in units) ...[
        ...u.quiz.map((q) => q.id),
        ...u.reading.qs.map((q) => q.id),
        ...u.dialogue.turns.map((q) => q.id),
      ],
    ];
    expect(ids.toSet().length, ids.length,
        reason: 'duplicate ids: ${ids.where((id) => ids.where((x) => x == id).length > 1).toSet()}');
  });

  test('every unit is complete and every question is answerable', () {
    expect(units.length, greaterThanOrEqualTo(12));
    expect(units.map((u) => u.id).toSet().length, units.length);
    for (final u in units) {
      expect(u.vocab.length, 8, reason: u.id);
      expect(u.grammar.examples.length, greaterThanOrEqualTo(3), reason: u.id);
      expect(u.idioms.length, 2, reason: u.id);
      expect(u.reading.text.isNotEmpty, isTrue, reason: u.id);
      expect(u.reading.qs.length, 2, reason: u.id);
      expect(u.dialogue.lines.length, greaterThanOrEqualTo(4), reason: u.id);
      expect(u.quiz.length, 6, reason: u.id);
      expect(u.speak.length, 3, reason: u.id);
      for (final q in [
        ...u.quiz,
        ...u.reading.qs,
        ...u.dialogue.turns,
      ]) {
        if (q.type == 'mcq' || q.type == 'listen') {
          expect(q.choices.contains(q.answer), isTrue, reason: q.id);
        }
        if (q.type == 'listen') {
          expect(q.say.isNotEmpty, isTrue, reason: q.id);
          expect(q.choices.contains(q.say), isTrue, reason: q.id);
        }
        if (q.type == 'order') {
          // Every shuffled word must appear in the answer sentence.
          final answerWords = q.answer.toLowerCase().split(' ');
          for (final w in q.choices) {
            expect(answerWords.contains(w.toLowerCase()), isTrue,
                reason: '${q.id}: "$w" missing from "${q.answer}"');
          }
          expect(q.choices.length, answerWords.length, reason: q.id);
        }
        if (q.type == 'type') {
          expect(q.answer.isNotEmpty, isTrue, reason: q.id);
        }
      }
    }
  });
}
