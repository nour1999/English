import 'package:flutter/material.dart';
import 'models.dart';
import 'util.dart';
import 'data_assess.dart';
import 'main.dart' show HomeScreen;

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({super.key});
  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  int index = 0;
  String? picked;
  final answers = <bool>[];

  @override
  Widget build(BuildContext context) {
    final done = index >= assessmentQs.length;
    if (done) {
      final level = levelFromAnswers(answers);
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('خلصنا الاختبار 🎉', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              Text('نقطة بداية تقريبية للتدريب: ${levelName(level)}',
                  style: const TextStyle(fontSize: 19, color: teal, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              const Text('ده اختبار قصير (٣٠ سؤال) بيدّيك نقطة بداية تقريبية بس، مش شهادة ولا تقييم رسمي لمستوى CEFR. لو الدروس حسيتها سهلة أو صعبة افتح أي مستوى تاني أو أعد الاختبار.',
                  textAlign: TextAlign.center, style: TextStyle(height: 1.6)),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  final p = Progress.instance;
                  p.level = level;
                  p.assessed = true;
                  p.save();
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const HomeScreen()), (_) => false);
                },
                child: const Text('يلا نبدأ'),
              ),
            ]),
          ),
        ),
      );
    }
    final q = assessmentQs[index];
    final checked = picked != null;
    final isAns = checked && norm(picked!) == norm(q.answer);
    return Scaffold(
      appBar: AppBar(title: Text('اختبار المستوى · سؤال ${index + 1} من ${assessmentQs.length}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LinearProgressIndicator(value: index / assessmentQs.length),
          const SizedBox(height: 20),
          _prompt(q.promptAr),
          const SizedBox(height: 16),
          ...q.choices.map((c) {
            final correct = norm(c) == norm(q.answer);
            Color? bg;
            if (checked && correct) bg = teal.withOpacity(0.25);
            if (checked && c == picked && !correct) bg = wrong.withOpacity(0.2);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(backgroundColor: bg),
                onPressed: checked ? null : () => setState(() => picked = c),
                child: _choice(c),
              ),
            );
          }),
          const Spacer(),
          if (checked)
            FilledButton(
              onPressed: () {
                answers.add(isAns);
                setState(() {
                  index++;
                  picked = null;
                });
              },
              child: Text(index + 1 == assessmentQs.length ? 'النتيجة' : 'السؤال اللي بعده'),
            ),
        ]),
      ),
    );
  }

  Widget _prompt(String s) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(s).length;
    if (latin > s.length / 2) return enText(s, size: 20, bold: true);
    return Text(s, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700));
  }

  Widget _choice(String c) {
    final latin = RegExp(r'[a-zA-Z]').allMatches(c).length;
    if (latin > c.length / 2) return enText(c, size: 16);
    return Text(c, style: const TextStyle(fontSize: 16));
  }
}

/// Generic quiz runner: mcq, listen, order, type.
class QuizScreen extends StatefulWidget {
  final String title;
  final List<Q> qs;
  final Unit? unit;
  final bool reviewMode;
  const QuizScreen({super.key, required this.title, required this.qs, this.unit, this.reviewMode = false});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  bool checked = false;
  bool lastCorrect = false;
  int correctCount = 0;
  String mcqPick = '';
  List<String> built = [];
  List<String> pool = [];
  final textCtrl = TextEditingController();

  Q get q => widget.qs[index];
  bool get finished => index >= widget.qs.length;

  @override
  void initState() {
    super.initState();
    _prepare(q);
  }

  void _prepare(Q q) {
    built = [];
    pool = List.of(q.choices);
    mcqPick = '';
    textCtrl.clear();
    checked = false;
    if (q.type == 'listen') say(q.say);
  }

  void _check(String given) {
    final ok = isCorrect(q, given);
    final p = Progress.instance;
    setState(() {
      checked = true;
      lastCorrect = ok;
      if (ok) correctCount++;
    });
    if (ok) {
      if (widget.reviewMode) p.clearMistake(q.id);
    } else {
      p.addMistake(q.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (finished) return _result();
    final passScore = (widget.qs.length * 0.66).ceil();
    return Scaffold(
      appBar: AppBar(title: Text('${widget.title} · ${index + 1}/${widget.qs.length}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          LinearProgressIndicator(value: index / widget.qs.length),
          const SizedBox(height: 16),
          if (q.promptAr.isNotEmpty) mixedText(q.promptAr),
          if (q.type == 'listen')
            IconButton(
              iconSize: 44,
              icon: const Icon(Icons.volume_up_rounded, color: teal),
              onPressed: () => say(q.say),
            ),
          const SizedBox(height: 12),
          if (q.type == 'mcq' || q.type == 'listen') ..._mcqChoices(),
          if (q.type == 'order') ..._orderBuilder(),
          if (q.type == 'type') _typeField(),
          const Spacer(),
          if (checked)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (lastCorrect ? teal : wrong).withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(lastCorrect ? 'صح ✅' : 'غلط — الإجابة: ${isoLtr(q.answer)}',
                    style: TextStyle(color: lastCorrect ? teal : wrong, fontWeight: FontWeight.w700)),
                if (q.why.isNotEmpty) Text(isoLtr(q.why), style: const TextStyle(fontSize: 13)),
              ]),
            ),
          const SizedBox(height: 8),
          if (checked)
            FilledButton(
              onPressed: () {
                setState(() {
                  index++;
                  if (!finished) _prepare(q);
                });
              },
              child: Text(index + 1 == widget.qs.length ? 'النتيجة' : 'التالي'),
            )
          else if (q.type == 'order')
            FilledButton(
              onPressed: built.isEmpty ? null : () => _check(built.join(' ')),
              child: const Text('تأكيد'),
            )
          else if (q.type == 'type')
            FilledButton(
              onPressed: () => _check(textCtrl.text),
              child: const Text('تأكيد'),
            ),
        ]),
      ),
    );
  }

  List<Widget> _mcqChoices() {
    return q.choices.map((c) {
      final correct = norm(c) == norm(q.answer);
      Color? bg;
      if (checked && correct) bg = teal.withOpacity(0.25);
      if (checked && c == mcqPick && !correct) bg = wrong.withOpacity(0.2);
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(backgroundColor: bg),
          onPressed: checked
              ? null
              : () {
                  setState(() => mcqPick = c);
                  _check(c);
                },
          child: Builder(builder: (_) {
            final latin = RegExp(r'[a-zA-Z]').allMatches(c).length;
            if (latin > c.length / 2) return enText(c, size: 16);
            return Text(c, style: const TextStyle(fontSize: 16));
          }),
        ),
      );
    }).toList();
  }

  List<Widget> _orderBuilder() {
    return [
      Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Wrap(spacing: 6, runSpacing: 6, children: [
          for (var i = 0; i < built.length; i++)
            InputChip(
              label: Text(built[i]),
              onDeleted: checked
                  ? null
                  : () => setState(() {
                        pool.add(built[i]);
                        built.removeAt(i);
                      }),
            ),
        ]),
      ),
      const SizedBox(height: 12),
      Wrap(spacing: 6, runSpacing: 6, children: [
        for (final w in pool)
          ActionChip(
            label: Text(w),
            onPressed: checked
                ? null
                : () => setState(() {
                      pool.remove(w);
                      built.add(w);
                    }),
          ),
      ]),
      const SizedBox(height: 8),
      TextButton(
        onPressed: checked ? null : () => setState(() => _prepare(q)),
        child: const Text('إعادة ترتيب'),
      ),
    ];
  }

  Widget _typeField() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: TextField(
        controller: textCtrl,
        enabled: !checked,
        autofocus: false,
        onSubmitted: (_) => _check(textCtrl.text),
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          hintText: 'Type the missing word...',
        ),
      ),
    );
  }

  Widget _result() {
    final total = widget.qs.length;
    final passScore = (total * 0.66).ceil();
    final pct = (correctCount * 100 / total).round();
    final passed = correctCount >= passScore;
    final p = Progress.instance;
    if (widget.unit != null && passed) {
      p.completeUnit(widget.unit!.id, pct);
    } else if (widget.reviewMode && total > 0) {
      p.touchStreak();
    }
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('$correctCount من $total صح ($pct%)',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(
              passed || widget.reviewMode
                  ? 'كويس يا نور 👏 النار بتكبر — اليوم اتحسب في الستريك 🔥'
                  : 'قريب! محتاج $passScore من $total صح عشان تعدّي الدرس. راجع الدرس وجرب تاني.',
              textAlign: TextAlign.center,
              style: const TextStyle(height: 1.6),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('تمام'),
            ),
          ]),
        ),
      ),
    );
  }
}
