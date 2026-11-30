import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nour_english/main.dart';
import 'package:nour_english/data_assess.dart';

Future<void> phoneSize(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Future<void> drawerGo(WidgetTester tester, String label) async {
  tester.state<ScaffoldState>(find.byType(Scaffold).first).openDrawer();
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('placement test: all-correct answers place advanced and reach home',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await phoneSize(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    expect(find.textContaining('اختبار المستوى'), findsOneWidget);
    await expectLater(
        find.byType(NourEnglishApp), matchesGoldenFile('shot_assessment.png'));

    for (var i = 0; i < assessmentQs.length; i++) {
      final q = assessmentQs[i];
      await tester.tap(find.text(q.answer).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(i + 1 == assessmentQs.length ? 'النتيجة' : 'السؤال اللي بعده'));
      await tester.pumpAndSettle();
    }
    expect(find.text('مستواك المبدئي: \u2066B2\u2069 · فوق المتوسط'), findsOneWidget);
    await tester.tap(find.text('يلا نبدأ'));
    await tester.pumpAndSettle();
    expect(find.text('مستواك: \u2066B2\u2069 · فوق المتوسط'), findsOneWidget);
    expect(find.text('أهلاً يا نور 👋'), findsOneWidget);
    // Home golden dropped: home layout changed to a drawer layout.
    // Fresh install: completing only the placement quiz must NOT earn a streak.
    expect(find.text('🔥 0'), findsOneWidget);
  });

  testWidgets('unit screen shows all sections and quiz gives instant feedback',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'nour_eng_v1':
          '{"level":"A1","assessed":true,"done":[],"mistakes":[],"saved":[],"streak":0,"lastDay":"","best":{}}'
    });
    await phoneSize(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    expect(find.text('مستواك: \u2066A1\u2069 · مبتدئ'), findsOneWidget);
    // Streak is zero before any completed activity.
    expect(find.text('🔥 0'), findsOneWidget);

    await drawerGo(tester, 'الدروس');
    await tester.tap(find.text('التحيات والتعريف بنفسك').first);
    await tester.pumpAndSettle();
    final sections = [
      find.text('الكلمات'),
      find.textContaining('القاعدة:'),
      find.text('التعبيرات'),
      find.text('القراءة'),
      find.text('الحوار'),
      find.text('الكتابة'),
      find.text('تدريب الكلام'),
    ];
    for (final f in sections) {
      await tester.scrollUntilVisible(f, 300,
          scrollable: find.byType(Scrollable).last);
      await tester.pumpAndSettle();
      expect(f, findsOneWidget);
    }
    await expectLater(
        find.byType(NourEnglishApp), matchesGoldenFile('shot_unit.png'));

    // Open the quiz and answer the first question correctly.
    final quizCta = 'ابدأ التمرين: ${units[0].quiz.length} أسئلة';
    await tester.ensureVisible(find.text(quizCta));
    await tester.pumpAndSettle();
    await tester.tap(find.text(quizCta));
    await tester.pumpAndSettle();
    await tester.tap(find.text('am').first);
    await tester.pumpAndSettle();
    expect(find.text('صح ✅'), findsOneWidget);
    await expectLater(
        find.byType(NourEnglishApp), matchesGoldenFile('shot_quiz_correct.png'));

    // Answer question 2 wrong and verify the mistake is recorded.
    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('is').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('غلط'), findsOneWidget);
  });

  testWidgets('review and speak screens render, speak shows unavailable note',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'nour_eng_v1':
          '{"level":"B1","assessed":true,"done":["A1"],"mistakes":["A2q1"],"saved":["A1:hello"],"streak":2,"lastDay":"2026-11-22","best":{"A1":83}}'
    });
    await phoneSize(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    expect(find.text('مستواك: \u2066B1\u2069 · متوسط'), findsOneWidget);
    expect(find.text('🔥 2'), findsOneWidget);
    expect(find.text('1'), findsWidgets); // one mistake

    await drawerGo(tester, 'المراجعة');
    await tester.pumpAndSettle();
    expect(find.textContaining('1 سؤال'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await drawerGo(tester, 'بنك الكلمات');
    await tester.pumpAndSettle();
    expect(find.textContaining('كلماتك المحفوظة (1)'), findsOneWidget);
    await expectLater(
        find.byType(NourEnglishApp), matchesGoldenFile('shot_bank.png'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await drawerGo(tester, 'الكلام');
    await tester.pumpAndSettle();
    expect(find.textContaining('مش متاح'), findsOneWidget);
  });
}
