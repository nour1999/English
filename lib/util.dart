import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models.dart';

const sand = Color(0xFFF4EFEC);
const ink = Color(0xFF251F21);
const teal = Color(0xFF4E8A7A);
const wrong = Color(0xFFD42B36);

final tts = FlutterTts();

Future<void> initTts() async {
  try {
    await tts
        .setLanguage('en-US')
        .timeout(const Duration(seconds: 3), onTimeout: () {});
    await tts
        .setSpeechRate(0.45)
        .timeout(const Duration(seconds: 3), onTimeout: () {});
  } catch (_) {}
}

void say(String text) {
  try {
    tts.stop().catchError((_) {});
    tts.speak(text).catchError((_) {});
  } catch (_) {}
}

String norm(String s) => s
    .toLowerCase()
    .replaceAll(RegExp(r"[^a-z0-9 ]"), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

bool isCorrect(Q q, String given) {
  final options = [q.answer, ...q.accept];
  return options.any((a) => norm(a) == norm(given));
}

const kLevels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

const _levelAr = {
  'A1': 'مبتدئ',
  'A2': 'أساسي',
  'B1': 'متوسط',
  'B2': 'فوق المتوسط',
  'C1': 'متقدم',
  'C2': 'إتقان',
};

/// Display name such as "B1 · متوسط". Old saved values (A/B/C) are migrated on load.
String levelName(String level) =>
    _levelAr.containsKey(level) ? '\u2066$level\u2069 · ${_levelAr[level]}' : 'مبتدئ';

String levelAr(String level) => _levelAr[level] ?? 'مبتدئ';

String migrateLevel(String l) =>
    l == 'A' ? 'A1' : l == 'B' ? 'B1' : l == 'C' ? 'B2' : l;

class Progress extends ChangeNotifier {
  static const _key = 'nour_eng_v1';
  static final Progress instance = Progress._();
  Progress._();

  String level = '';
  bool assessed = false;
  Set<String> done = {};
  List<String> mistakes = [];
  Set<String> saved = {};
  int streak = 0;
  String lastDay = '';
  Map<String, int> best = {};
  bool ready = false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) {
      level = '';
      assessed = false;
      done = {};
      mistakes = [];
      saved = {};
      streak = 0;
      lastDay = '';
      best = {};
    } else {
      final d = jsonDecode(raw) as Map<String, dynamic>;
      level = migrateLevel((d['level'] ?? '') as String);
      assessed = d['assessed'] ?? false;
      done = Set<String>.from(d['done'] ?? []);
      mistakes = List<String>.from(d['mistakes'] ?? []);
      saved = Set<String>.from(d['saved'] ?? []);
      streak = d['streak'] ?? 0;
      lastDay = d['lastDay'] ?? '';
      best = Map<String, int>.from(d['best'] ?? {});
    }
    ready = true;
    notifyListeners();
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode({
      'level': level,
      'assessed': assessed,
      'done': done.toList(),
      'mistakes': mistakes,
      'saved': saved.toList(),
      'streak': streak,
      'lastDay': lastDay,
      'best': best,
    }));
    notifyListeners();
  }

  String _day(DateTime d) => '${d.year}-${d.month}-${d.day}';

  void touchStreak() {
    final now = DateTime.now();
    final today = _day(now);
    if (lastDay == today) return;
    final yesterday = _day(now.subtract(const Duration(days: 1)));
    streak = (lastDay == yesterday) ? streak + 1 : 1;
    lastDay = today;
    save();
  }

  void addMistake(String id) {
    if (!mistakes.contains(id)) {
      mistakes.add(id);
      save();
    }
  }

  void clearMistake(String id) {
    if (mistakes.remove(id)) save();
  }

  void toggleSaved(String key) {
    if (!saved.remove(key)) saved.add(key);
    save();
  }

  void completeUnit(String unitId, int pct) {
    done.add(unitId);
    if ((best[unitId] ?? 0) < pct) best[unitId] = pct;
    touchStreak();
    save();
  }
}

/// Small English (LTR) text widget.
Widget enText(String text,
    {double size = 16, bool bold = false, Color color = ink, TextAlign align = TextAlign.left}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Text(text,
        textAlign: align,
        style: TextStyle(
            fontSize: size,
            fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            color: color,
            height: 1.4)),
  );
}

Widget sectionTitle(String text) => Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: ink)),
    );

Widget speakIcon(String text, {double size = 22}) => IconButton(
      icon: Icon(Icons.volume_up_rounded, color: teal, size: size),
      onPressed: () => say(text),
      tooltip: 'اسمع',
      visualDensity: VisualDensity.compact,
    );

/// Renders a possibly multi-line mixed Arabic/English string: each line gets
/// explicit direction (Latin-dominant lines LTR, others RTL) so English
/// prompts and mixed instructions never garble under the app's RTL shell.
Widget mixedText(String s, {double size = 17, bool bold = false, Color color = ink}) {
  bool latinDominant(String l) {
    final lat = RegExp(r'[A-Za-z]').allMatches(l).length;
    final arb = RegExp(r'[\u0600-\u06FF]').allMatches(l).length;
    return lat > arb;
  }
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: s.split('\n').map((l) {
      final isLatin = latinDominant(l);
      return Directionality(
        textDirection: isLatin ? TextDirection.ltr : TextDirection.rtl,
        child: Text(l,
            textAlign: isLatin ? TextAlign.left : TextAlign.right,
            style: TextStyle(fontSize: size, color: color,
                fontWeight: bold ? FontWeight.w600 : FontWeight.normal, height: 1.5)),
      );
    }).toList(),
  );
}


/// Wraps runs of Latin text in left-to-right isolates so English words and
/// phrases keep their order inside Arabic sentences.
final _latinRun = RegExp(r"[A-Za-z][A-Za-z0-9'\u2019\-/]*(?: [A-Za-z0-9'\u2019\-/]+)*");
String isoLtr(String s) =>
    s.replaceAllMapped(_latinRun, (m) => '\u2066${m[0]}\u2069');
