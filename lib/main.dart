import 'package:flutter/material.dart';
import 'models.dart';
import 'util.dart';
import 'data_a.dart';
import 'data_b.dart';
import 'data_c.dart';
import 'data_assess.dart';
import 'screens_unit.dart';
import 'screens_quiz.dart';
import 'screens_extra.dart';
import 'screens_ai.dart';

final units = <Unit>[...unitsA, ...unitsB, ...unitsC];

final allQ = <String, Q>{
  for (final q in assessmentQs) q.id: q,
  for (final u in units) ...{
    for (final q in u.quiz) q.id: q,
    for (final q in u.reading.qs) q.id: q,
    for (final q in u.dialogue.turns) q.id: q,
  },
};

Unit? nextUnit(Progress p) {
  final order = ['A', 'B', 'C'];
  final start = order.indexOf(p.level.isEmpty ? 'A' : p.level);
  for (var i = start; i < order.length; i++) {
    for (final u in units.where((u) => u.level == order[i])) {
      if (!p.done.contains(u.id)) return u;
    }
  }
  return null;
}

void main() {
  runApp(const NourEnglishApp());
}

class NourEnglishApp extends StatelessWidget {
  const NourEnglishApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'إنجليزي نور',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        fontFamilyFallback: const ['NotoNaskh', 'Roboto'],
        scaffoldBackgroundColor: sand,
        colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: teal),
        appBarTheme: const AppBarTheme(
            backgroundColor: sand, foregroundColor: ink, elevation: 0),
      ),
      builder: (ctx, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const SplashGate(),
    );
  }
}

class SplashGate extends StatefulWidget {
  const SplashGate({super.key});
  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  @override
  void initState() {
    super.initState();
    Future.wait([Progress.instance.load(), initTts()]).then((_) {
      if (!mounted) return;
      final p = Progress.instance;
      Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (_) => p.assessed ? const HomeScreen() : const AssessmentScreen()));
    });
  }

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: CircularProgressIndicator()));
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) {
        final next = nextUnit(p);
        return Scaffold(
          appBar: AppBar(title: const Text('إنجليزي نور')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('أهلاً يا نور 👋',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: ink)),
              const SizedBox(height: 4),
              Text('مستواك: ${levelName(p.level)}',
                  style: const TextStyle(fontSize: 15, color: ink)),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AssessmentScreen())),
                child: const Text('إعادة اختبار المستوى'),
              ),
              const SizedBox(height: 8),
              Row(children: [
                _statChip('🔥 ${p.streak}', 'يوم متواصل'),
                _statChip('\u2066${p.done.length} / ${units.length}\u2069', 'درس مكتمل'),
                _statChip('${p.mistakes.length}', 'خطأ للمراجعة'),
              ]),
              const SizedBox(height: 16),
              if (next != null)
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      textStyle: const TextStyle(fontSize: 17, fontFamily: 'Roboto', fontFamilyFallback: ['NotoNaskh', 'Roboto'])),
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => UnitScreen(unit: next))),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text('كمّل: ${next.titleAr}'),
                )
              else
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('ماشاء الله، خلصت كل الدروس المتاحة 👏 راجع أخطاءك وكلماتك كل يوم.'),
                  ),
                ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AiChatScreen())),
                  icon: const Icon(Icons.smart_toy_rounded),
                  label: const Text('محادثة إنجليزي بالذكاء الاصطناعي'),
                ),
              ),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(
                    child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ReviewScreen())),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('المراجعة'),
                )),
                const SizedBox(width: 8),
                Expanded(
                    child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const VocabBankScreen())),
                  icon: const Icon(Icons.bookmark_rounded),
                  label: const Text('بنك الكلمات'),
                )),
                const SizedBox(width: 8),
                Expanded(
                    child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SpeakScreen())),
                  icon: const Icon(Icons.mic_rounded),
                  label: const Text('الكلام'),
                )),
              ]),
              const SizedBox(height: 20),
              for (final lvl in ['A', 'B', 'C']) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 4),
                  child: Text(
                      lvl == 'A' ? 'مبتدئ' : lvl == 'B' ? 'متوسط' : 'متقدم',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700, color: ink)),
                ),
                for (final u in units.where((u) => u.level == lvl))
                  Card(
                    child: ListTile(
                      leading: Icon(
                        p.done.contains(u.id)
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        color: p.done.contains(u.id) ? teal : Colors.grey,
                      ),
                      title: Text(u.titleAr,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(u.titleEn,
                          textDirection: TextDirection.ltr,
                          textAlign: TextAlign.right),
                      trailing: p.best[u.id] != null
                          ? Text('${p.best[u.id]}%',
                              style: const TextStyle(color: teal, fontWeight: FontWeight.w700))
                          : null,
                      onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => UnitScreen(unit: u))),
                    ),
                  ),
              ],
              const SizedBox(height: 16),
              const Text(
                'النسخة الأولى: 12 درسًا كاملًا. تقدّمك وستريك محفوظين على الموبايل ده.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _statChip(String value, String label) => Expanded(
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w700, color: ink)),
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
            ]),
          ),
        ),
      );
}
