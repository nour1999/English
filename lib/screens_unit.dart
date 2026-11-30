import 'package:flutter/material.dart';
import 'models.dart';
import 'util.dart';
import 'screens_quiz.dart';
import 'screens_extra.dart';

class UnitScreen extends StatelessWidget {
  final Unit unit;
  const UnitScreen({super.key, required this.unit});

  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) => Scaffold(
        appBar: AppBar(title: Text('${unit.id} · ${unit.titleAr}')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            enText(unit.titleEn, size: 14, color: Colors.black54),
            sectionTitle('الكلمات'),
            ...unit.vocab.map((v) => _vocabRow(p, v)),
            sectionTitle('القاعدة: ${unit.grammar.title}'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(unit.grammar.ar, style: const TextStyle(fontSize: 15, height: 1.6)),
                    const Divider(height: 20),
                    ...unit.grammar.examples.map((e) => Row(children: [
                          speakIcon(e, size: 20),
                          Expanded(child: enText(e, size: 15)),
                        ])),
                  ],
                ),
              ),
            ),
            sectionTitle('التعبيرات'),
            ...unit.idioms.map((i) => Card(
                  child: ListTile(
                    leading: IconButton(
                        icon: const Icon(Icons.volume_up_rounded, color: teal),
                        onPressed: () => say(i.ex)),
                    title: enText(i.en, bold: true),
                    subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(i.ar, style: const TextStyle(fontSize: 14)),
                      enText(i.ex, size: 13, color: Colors.black54),
                    ]),
                  ),
                )),
            sectionTitle('القراءة'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: enText(unit.reading.text, size: 15)),
                  ]),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => say(unit.reading.text),
                      icon: const Icon(Icons.volume_up_rounded, size: 20),
                      label: const Text('اسمع الفقرة'),
                    ),
                  ),
                ]),
              ),
            ),
            ...unit.reading.qs.map((q) => InlineMcq(q: q)),
            sectionTitle('الحوار'),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: unit.dialogue.lines
                      .map((l) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: Row(children: [
                              speakIcon(l.en, size: 20),
                              Expanded(
                                  child: enText('${l.who}: ${l.en}', size: 15)),
                            ]),
                          ))
                      .toList(),
                ),
              ),
            ),
            ...unit.dialogue.turns.map((q) => InlineMcq(q: q)),
            sectionTitle('الكتابة'),
            _WritingBox(writing: unit.writing),
            sectionTitle('تدريب الكلام'),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => SpeakScreen(sentences: unit.speak))),
              icon: const Icon(Icons.mic_rounded),
              label: const Text('انطق جمل الدرس وشوف التطبيق فهم إيه'),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  textStyle: const TextStyle(fontSize: 17, fontFamily: 'Roboto', fontFamilyFallback: ['NotoNaskh', 'Roboto'])),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => QuizScreen(
                      title: 'تمرين ${unit.id}', qs: unit.quiz, unit: unit))),
              icon: const Icon(Icons.quiz_rounded),
              label: Text(p.done.contains(unit.id)
                  ? 'إعادة التمرين'
                  : 'ابدأ التمرين: ${unit.quiz.length} أسئلة'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _vocabRow(Progress p, Vocab v) {
    final key = '${unit.id}:${v.w}';
    final saved = p.saved.contains(key);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(children: [
          IconButton(
            icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border,
                color: saved ? teal : Colors.grey),
            tooltip: 'احفظ في بنك الكلمات',
            onPressed: () => p.toggleSaved(key),
          ),
          speakIcon(v.w, size: 20),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              enText(v.w, bold: true),
              Text(v.ar, style: const TextStyle(fontSize: 13, color: Colors.black87)),
              InkWell(
                onTap: () => say(v.ex),
                child: enText(v.ex, size: 13, color: Colors.black54),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _WritingBox extends StatefulWidget {
  final Writing writing;
  const _WritingBox({required this.writing});
  @override
  State<_WritingBox> createState() => _WritingBoxState();
}

class _WritingBoxState extends State<_WritingBox> {
  bool showModel = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          mixedText(widget.writing.promptAr, size: 15),
          const SizedBox(height: 8),
          Directionality(
            textDirection: TextDirection.ltr,
            child: TextField(
              minLines: 2,
              maxLines: 5,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Write here in English...',
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => setState(() => showModel = !showModel),
            child: Text(showModel ? 'إخفاء الإجابة النموذجية' : 'عرض الإجابة النموذجية'),
          ),
          if (showModel) ...[
            const SizedBox(height: 8),
            enText(widget.writing.modelEn, size: 15),
            const SizedBox(height: 4),
            const Text('قارن إجابتك بالنموذج بنفسك — مش لازم تكون زيها بالظبط.',
                style: TextStyle(fontSize: 12, color: Colors.black54)),
          ],
        ]),
      ),
    );
  }
}

/// Inline multiple-choice with immediate feedback; records mistakes.
class InlineMcq extends StatefulWidget {
  final Q q;
  final bool reviewMode;
  const InlineMcq({super.key, required this.q, this.reviewMode = false});
  @override
  State<InlineMcq> createState() => _InlineMcqState();
}

class _InlineMcqState extends State<InlineMcq> {
  String? picked;
  bool get checked => picked != null;
  @override
  Widget build(BuildContext context) {
    final q = widget.q;
    final p = Progress.instance;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (q.promptAr.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _promptText(q.promptAr),
            ),
          ...q.choices.map((c) {
            final isAns = norm(c) == norm(q.answer);
            Color? bg;
            if (checked && isAns) bg = teal.withOpacity(0.25);
            if (checked && c == picked && !isAns) bg = wrong.withOpacity(0.2);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: bg,
                    alignment: AlignmentDirectional.centerStart,
                  ),
                  onPressed: checked
                      ? null
                      : () {
                          setState(() => picked = c);
                          if (isAns) {
                            if (widget.reviewMode) p.clearMistake(q.id);
                          } else {
                            p.addMistake(q.id);
                          }
                        },
                  child: _choiceText(c),
                ),
              ),
            );
          }),
          if (checked) ...[
            const SizedBox(height: 6),
            Text(
              norm(picked!) == norm(q.answer) ? 'صح ✅' : 'غلط — الإجابة: ${q.answer}',
              style: TextStyle(
                  color: norm(picked!) == norm(q.answer) ? teal : wrong,
                  fontWeight: FontWeight.w700),
            ),
            if (q.why.isNotEmpty)
              Text(q.why, style: const TextStyle(fontSize: 13, color: Colors.black87)),
          ],
        ]),
      ),
    );
  }

  Widget _promptText(String s) {
    // If the prompt is mostly Latin, render LTR English; otherwise Arabic RTL.
    final latin = RegExp(r'[a-zA-Z]').allMatches(s).length;
    if (latin > s.length / 2) return enText(s, size: 15, bold: true);
    return Text(s, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600));
  }

  Widget _choiceText(String c) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(c).length;
    if (latin > c.length / 2) return enText(c, size: 15);
    return Text(c, style: const TextStyle(fontSize: 15));
  }
}
