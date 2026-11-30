import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nour_english/screens_ai.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('AI chat shows setup without key, then chat after saving key',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'nour_eng_v1':
          '{"level":"A","assessed":true,"done":[],"mistakes":[],"saved":[],"streak":0,"lastDay":"","best":{}}'
    });
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    // Mock flutter_secure_storage platform channel with an in-memory map.
    final mem = <String, String?>{};
    const ch = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(ch,
        (call) async {
      final args = (call.arguments as Map?)?.cast<String, dynamic>() ?? {};
      switch (call.method) {
        case 'read':
          return mem[args['key']];
        case 'write':
          mem[args['key']] = args['value'] as String?;
          return null;
        case 'delete':
          mem.remove(args['key']);
          return null;
        case 'readAll':
          return mem;
        default:
          return null;
      }
    });
    addTearDown(() =>
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(ch, null));

    // Plugin futures (secure storage, speech) do not complete under fake
    // async, so run the plugin-dependent parts on the real event loop.
    await tester.runAsync(() async {
      await tester.pumpWidget(MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
              useMaterial3: true,
              fontFamily: 'Roboto',
              fontFamilyFallback: const ['NotoNaskh', 'Roboto'],
              scaffoldBackgroundColor: const Color(0xFFF4EFEC),
              colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xFF4E8A7A),
                  primary: const Color(0xFF4E8A7A)),
              appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xFFF4EFEC),
                  foregroundColor: Color(0xFF251F21),
                  elevation: 0)),
          builder: (ctx, child) => Directionality(
              textDirection: TextDirection.rtl, child: child!),
          home: const AiChatScreen(),
        ));
      await Future<void>.delayed(const Duration(milliseconds: 300));
      await tester.pump();
    });

    // Without a key: setup screen with the API key field.
    expect(find.text('احفظ وابدأ المحادثة'), findsOneWidget);
    expect(find.text('API key'), findsOneWidget);
    await expectLater(
        find.byType(MaterialApp), matchesGoldenFile('shot_ai_setup.png'));

    // Enter a dummy key and save: chat view appears, no network call.
    await tester.runAsync(() async {
      await tester.enterText(find.byType(TextField).first, 'test-key-123');
      await tester.tap(find.text('احفظ وابدأ المحادثة'));
      await Future<void>.delayed(const Duration(milliseconds: 200));
      await tester.pump();
    });
    expect(find.text('محادثة إنجليزي'), findsOneWidget);
    expect(mem['gemini_api_key'], 'test-key-123');
    expect(find.text('Type in English...'), findsOneWidget);
  });
}
