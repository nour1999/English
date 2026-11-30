import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:url_launcher/url_launcher.dart';
import 'models.dart';
import 'util.dart';
import 'main.dart' show units, allQ;
import 'screens_quiz.dart';
import 'screens_video.dart';

Future<void> openYouglish(String word) async {
  final uri = Uri.parse('https://youglish.com/pronounce/${Uri.encodeComponent(word)}/english');
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) {
        final qs = p.mistakes.map((id) => allQ[id]).whereType<Q>().toList();
        return Scaffold(
          appBar: AppBar(title: const Text('مراجعة الأخطاء')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: qs.isEmpty
                ? const Center(
                    child: Text(
                    'مفيش أخطاء محفوظة دلوقتي 👏\nكل ما تغلط في تمرين، السؤال بييجي هنا لحد ما تظبطه.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 1.7),
                  ))
                : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text('عندك ${qs.length} سؤال غلطت فيهم قبل كده. جاوبهم صح هنا عشان يتشالوا من القايمة.',
                        style: const TextStyle(fontSize: 15, height: 1.6)),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                      onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => QuizScreen(
                              title: 'المراجعة', qs: qs, reviewMode: true))),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('ابدأ المراجعة'),
                    ),
                  ]),
          ),
        );
      },
    );
  }
}

class VocabBankScreen extends StatelessWidget {
  const VocabBankScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) {
        final all = <MapEntry<Unit, Vocab>>[
          for (final u in units) ...u.vocab.map((v) => MapEntry(u, v)),
        ];
        final savedWords =
            all.where((e) => p.saved.contains('${e.key.id}:${e.value.w}')).toList();
        return Scaffold(
          appBar: AppBar(title: const Text('بنك الكلمات')),
          body: ListView(padding: const EdgeInsets.all(16), children: [
            const Text(
              'دوس على الكلمة تسمعها، وعلى 🎬 تشوفها وتسمعها في مقاطع يوتيوب حقيقية جوه التطبيق (محتاجة إنترنت).',
              style: TextStyle(fontSize: 13, color: Colors.black54, height: 1.6),
            ),
            if (savedWords.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('لسه ماحفظتش كلمات. احفظ بالنجمة من أي درس وهتظهر هنا الأول.'),
              )
            else ...[
              sectionTitle('كلماتك المحفوظة (${savedWords.length})'),
              ...savedWords.map((e) => _row(context, p, e.key, e.value)),
            ],
            sectionTitle('كل كلمات الدروس'),
            for (final u in units) ...[
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4),
                child: Text('${u.id} · ${u.titleAr}',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              ),
              ...u.vocab.map((v) => _row(context, p, u, v)),
            ],
          ]),
        );
      },
    );
  }

  Widget _row(BuildContext context, Progress p, Unit u, Vocab v) {
    final key = '${u.id}:${v.w}';
    final isSaved = p.saved.contains(key);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(children: [
          IconButton(
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: isSaved ? teal : Colors.grey),
            onPressed: () => p.toggleSaved(key),
          ),
          IconButton(
            icon: const Icon(Icons.ondemand_video_rounded, color: teal),
            tooltip: 'شوفها في فيديوهات حقيقية',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => VocabVideoScreen(word: v.w))),
          ),
          Expanded(
            child: InkWell(
              onTap: () => say('${v.w}. ${v.ex}'),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                enText(v.w, bold: true),
                Text(v.ar, style: const TextStyle(fontSize: 13)),
                enText(v.ex, size: 12, color: Colors.black54),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class SpeakScreen extends StatefulWidget {
  final List<String>? sentences;
  const SpeakScreen({super.key, this.sentences});
  @override
  State<SpeakScreen> createState() => _SpeakScreenState();
}

class _SpeakScreenState extends State<SpeakScreen> {
  final speech = SpeechToText();
  bool available = false;
  bool listening = false;
  String heard = '';
  int index = 0;
  String error = '';

  List<String> get sentences {
    if (widget.sentences != null) return widget.sentences!;
    final p = Progress.instance;
    final order = ['A', 'B', 'C'];
    final max = order.indexOf(p.level.isEmpty ? 'A' : p.level);
    final list = <String>[
      for (var i = 0; i <= max; i++)
        for (final u in units.where((u) => u.level == order[i])) ...u.speak,
    ];
    return list.isEmpty ? units.first.speak : list;
  }

  @override
  void initState() {
    super.initState();
    () async {
      bool ok = false;
      try {
        ok = await speech.initialize(
            onError: (e) => setState(() => error = e.errorMsg));
      } catch (_) {
        ok = false;
      }
      if (mounted) setState(() => available = ok);
    }();
  }

  double matchPct(String target, String heard) {
    final t = norm(target).split(' ').where((w) => w.isNotEmpty).toList();
    final h = norm(heard).split(' ').where((w) => w.isNotEmpty).toList();
    if (t.isEmpty || h.isEmpty) return 0;
    var hit = 0;
    final used = List<bool>.filled(h.length, false);
    for (final w in t) {
      for (var i = 0; i < h.length; i++) {
        if (!used[i] && h[i] == w) {
          used[i] = true;
          hit++;
          break;
        }
      }
    }
    return hit * 100 / t.length;
  }

  Future<void> toggleListen() async {
    if (listening) {
      await speech.stop();
      if (mounted) setState(() => listening = false);
      return;
    }
    if (!available) return;
    setState(() {
      heard = '';
      listening = true;
    });
    await speech.listen(
      onResult: (r) => setState(() => heard = r.recognizedWords),
      localeId: 'en_US',
      listenFor: const Duration(seconds: 12),
      pauseFor: const Duration(seconds: 4),
    );
    if (mounted) setState(() => listening = speech.isListening);
  }

  @override
  Widget build(BuildContext context) {
    final s = sentences[index % sentences.length];
    final pct = heard.isEmpty ? null : matchPct(s, heard);
    return Scaffold(
      appBar: AppBar(title: const Text('تدريب الكلام')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('اسمع الجملة، وبعدين دوس المايك وقولها بصوتك. التطبيق هيعرض اللي فهمه من كلامك.',
              style: TextStyle(fontSize: 15, height: 1.6)),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                enText(s, size: 19, bold: true, align: TextAlign.center),
                IconButton(
                  icon: const Icon(Icons.volume_up_rounded, color: teal, size: 32),
                  onPressed: () => say(s),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          if (heard.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('التطبيق سمع:', style: TextStyle(fontSize: 13, color: Colors.black54)),
                  enText(heard, size: 16),
                  if (pct != null) ...[
                    const SizedBox(height: 6),
                    Text('الكلمات المطابقة: ${pct.round()}%',
                        style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: pct >= 70 ? teal : wrong)),
                  ],
                ]),
              ),
            ),
          if (error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('مشكلة في التعرف: $error',
                  style: const TextStyle(color: wrong, fontSize: 13)),
            ),
          if (!available)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'التعرف على الصوت مش متاح دلوقتي — ممكن يحتاج إذن المايكروفون أو إنترنت على بعض الأجهزة.',
                style: TextStyle(fontSize: 13, color: Colors.black54, height: 1.6),
              ),
            ),
          const Spacer(),
          Row(children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() {
                  index++;
                  heard = '';
                }),
                child: const Text('جملة تانية'),
              ),
            ),
            const SizedBox(width: 12),
            FloatingActionButton.large(
              backgroundColor: listening ? wrong : teal,
              onPressed: available ? toggleListen : null,
              child: Icon(listening ? Icons.stop_rounded : Icons.mic_rounded),
            ),
          ]),
          const SizedBox(height: 8),
          const Text(
            'التعرف التلقائي تقريبي ومش تقييم دقيق للنطق، وبيشتغل عن طريق خدمة الصوت في الموبايل نفسه — على بعض الأجهزة محتاج إنترنت.',
            style: TextStyle(fontSize: 11, color: Colors.black45, height: 1.5),
            textAlign: TextAlign.center,
          ),
        ]),
      ),
    );
  }
}
