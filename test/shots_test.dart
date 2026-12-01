import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nour_english/main.dart';

// Preview renders only. Run with SHOTS=1 and --update-goldens in CI.
final _skip = Platform.environment['SHOTS'] != '1';

Future<void> _phone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(780, 1688);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Future<void> _go(WidgetTester tester, String label) async {
  tester.state<ScaffoldState>(find.byType(Scaffold).first).openDrawer();
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const prefs =
      '{"level":"A1","assessed":true,"done":["A1"],"mistakes":[],"saved":[],"streak":3,"lastDay":"2026-11-30","best":{"A1":83}}';

  testWidgets('shots', (tester) async {
    SharedPreferences.setMockInitialValues({'nour_eng_v1': prefs});
    await _phone(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/home_fixture.png'));

    tester.state<ScaffoldState>(find.byType(Scaffold).first).openDrawer();
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/drawer.png'));
    await tester.tap(find.text('الدروس').last);
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/lessons.png'));

    await tester.tap(find.text('المفردات').first);
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/level_words.png'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('التحيات والتعريف بنفسك').first);
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/unit.png'));
  }, skip: _skip);

  testWidgets('shots fresh install home', (tester) async {
    SharedPreferences.setMockInitialValues({
      'nour_eng_v1':
          '{"level":"A1","assessed":true,"done":[],"mistakes":[],"saved":[],"streak":0,"lastDay":"","best":{}}'
    });
    await _phone(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/home_fresh.png'));
  }, skip: _skip);

  testWidgets('shots assessment', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await _phone(tester);
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle();
    await expectLater(find.byType(NourEnglishApp), matchesGoldenFile('shots/assessment.png'));
  }, skip: _skip);
}
