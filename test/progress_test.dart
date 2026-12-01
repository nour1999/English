import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nour_english/main.dart';

Future<double> frac(WidgetTester tester, List<String> done) async {
  final ids = done.map((e) => '"$e"').join(',');
  SharedPreferences.setMockInitialValues({
    'nour_eng_v1':
        '{"level":"A1","assessed":true,"done":[$ids],"mistakes":[],"saved":[],"streak":0,"lastDay":"","best":{}}'
  });
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(const NourEnglishApp());
  await tester.pumpAndSettle();
  return tester
      .widget<LinearProgressIndicator>(find.byKey(const Key('level_progress')))
      .value!;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final a1 = units.where((u) => u.level == 'A1').map((u) => u.id).toList();

  testWidgets('level progress is 0 on a fresh profile', (t) async {
    expect(await frac(t, []), 0.0);
  });
  testWidgets('level progress is 1/total after one unit', (t) async {
    expect(await frac(t, [a1.first]), closeTo(1 / a1.length, 1e-9));
  });
  testWidgets('level progress is 1 when every level unit is done', (t) async {
    expect(await frac(t, a1), 1.0);
  });
}
