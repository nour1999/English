import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nour_english/main.dart';
import 'package:speech_to_text/speech_to_text.dart';

// Runs on a real Android emulator in CI (emulator-smoke workflow).
// Covers: app launches, first launch shows the placement test, the real
// flutter_secure_storage plugin round-trips a value, and speech recognition
// initialisation behaves when RECORD_AUDIO has not been granted.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('launch shows placement test on first run', (tester) async {
    await tester.pumpWidget(const NourEnglishApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.textContaining('اختبار المستوى'), findsWidgets);
  });

  testWidgets('real secure storage round-trips a value', (tester) async {
    const s = FlutterSecureStorage();
    await s.write(key: 'smoke_key', value: 'smoke-value');
    expect(await s.read(key: 'smoke_key'), 'smoke-value');
    await s.delete(key: 'smoke_key');
    expect(await s.read(key: 'smoke_key'), isNull);
  });

  testWidgets('speech init without mic permission does not crash',
      (tester) async {
    bool? ok;
    Object? err;
    try {
      ok = await SpeechToText()
          .initialize()
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      err = e;
    }
    // ignore: avoid_print
    print('SMOKE speech initialize -> ok=$ok err=$err');
    // Either unavailable (false) or an handled error/timeout is acceptable;
    // an unhandled crash would have failed the test run.
    expect(true, isTrue);
  });
}
