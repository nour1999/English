import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();
  final data = await File('assets/fonts/NotoNaskhArabic-Regular.ttf').readAsBytes();
  final loader = FontLoader('NotoNaskh')
    ..addFont(Future.value(ByteData.sublistView(data)));
  await loader.load();
  return testMain();
}
