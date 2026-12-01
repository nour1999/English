import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// SHOTS=1 (CI preview step, with --update-goldens) writes renders to
/// test/shots/. Normal runs compare against the inspected baselines in
/// test/goldens/. Names in [pendingBaseline] have no inspected baseline yet
/// and are only rendered, not compared.
const pendingBaseline = <String>{
  'quiz_correct', 'bank', 'ai_setup', 'home_fixture', 'home_zero_progress',
  'drawer', 'lessons', 'level_words', 'unit', 'assessment'
};

bool get previewMode => Platform.environment['SHOTS'] == '1';

Future<void> shot(WidgetTester tester, Finder f, String name) async {
  if (previewMode) {
    await expectLater(f, matchesGoldenFile('shots/$name.png'));
  } else if (!pendingBaseline.contains(name)) {
    await expectLater(f, matchesGoldenFile('goldens/$name.png'));
  }
}
