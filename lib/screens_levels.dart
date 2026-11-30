import 'package:flutter/material.dart';
import 'models.dart';
import 'util.dart';
import 'screens_video.dart';
import 'main.dart' show units;

/// All vocabulary of one CEFR level, grouped by lesson, with sound, save and YouGlish.
class LevelVocabScreen extends StatelessWidget {
  final String level;
  const LevelVocabScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    final us = units.where((u) => u.level == level).toList();
    final count = us.fold<int>(0, (n, u) => n + u.vocab.length);
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) => Scaffold(
        appBar: AppBar(title: Text('مفردات ${levelName(level)}')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('$count كلمة في ${us.length} درس. دوس على الكلمة تسمعها، وعلى أيقونة الفيديو تشوفها في YouGlish.',
              style: const TextStyle(fontSize: 13, color: Colors.black54, height: 1.6)),
          for (final u in us) ...[
            Padding(
              padding: const EdgeInsets.only(top: 14, bottom: 4),
              child: Text(u.titleAr, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            for (final v in u.vocab) _vocabRow(context, p, u, v),
          ],
        ]),
      ),
    );
  }

  Widget _vocabRow(BuildContext context, Progress p, Unit u, Vocab v) {
    final key = '${u.id}:${v.w}';
    final isSaved = p.saved.contains(key);
    return Card(
      child: Row(children: [
        IconButton(
          icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: isSaved ? teal : Colors.grey),
          onPressed: () => p.toggleSaved(key),
        ),
        IconButton(
          icon: const Icon(Icons.ondemand_video_rounded, color: teal),
          tooltip: 'YouGlish',
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => VocabVideoScreen(word: v.w))),
        ),
        Expanded(
          child: InkWell(
            onTap: () => say('${v.w}. ${v.ex}'),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                enText(v.w, bold: true),
                Text(v.ar, style: const TextStyle(fontSize: 13)),
                enText(v.ex, size: 12, color: Colors.black54),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

/// All grammar points of one CEFR level, with Arabic explanation and examples.
class LevelGrammarScreen extends StatelessWidget {
  final String level;
  const LevelGrammarScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final us = units.where((u) => u.level == level).toList();
    return Scaffold(
      appBar: AppBar(title: Text('قواعد ${levelName(level)}')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final u in us)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(u.titleAr,
                    style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 4),
                mixedText(u.grammar.title, bold: true),
                const SizedBox(height: 6),
                Text(u.grammar.ar, style: const TextStyle(fontSize: 15, height: 1.6)),
                const SizedBox(height: 6),
                for (final ex in u.grammar.examples)
                  Row(children: [
                    speakIcon(ex, size: 20),
                    Expanded(child: enText(ex, size: 15)),
                  ]),
              ]),
            ),
          ),
      ]),
    );
  }
}
