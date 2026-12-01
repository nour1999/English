import 'package:flutter/material.dart';
import 'models.dart';
import 'util.dart';
import 'data_a.dart';
import 'data_b.dart';
import 'data_c.dart';
import 'data_assess.dart';
import 'data_new.dart';
import 'screens_unit.dart';
import 'screens_quiz.dart';
import 'screens_extra.dart';
import 'screens_ai.dart';
import 'screens_levels.dart';

final units = <Unit>[...unitsA, ...unitsB, ...unitsC, ...unitsNew];

final allQ = <String, Q>{
  for (final q in assessmentQs) q.id: q,
  for (final u in units) ...{
    for (final q in u.quiz) q.id: q,
    for (final q in u.reading.qs) q.id: q,
    for (final q in u.dialogue.turns) q.id: q,
  },
};

Unit? nextUnit(Progress p) {
  final order = kLevels;
  final start = order.indexOf(p.level.isEmpty ? 'A1' : p.level);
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
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: 5),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: const BorderSide(color: Color(0xFFE9E1DA))),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFC9DCD3)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          selectedColor: const Color(0xFFCFE6DC),
          side: const BorderSide(color: Color(0xFFE0D8D0)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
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
  // 'home' or 'lessons'. Other drawer entries open their own screens.
  String section = 'home';

  void _open(Widget screen) {
    Navigator.of(context).pop(); // close the drawer
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _show(String s) {
    Navigator.of(context).pop();
    setState(() => section = s);
  }

  Widget _drawerItem(IconData icon, String label, VoidCallback onTap,
          {bool selected = false}) =>
      ListTile(
        leading: Icon(icon, color: selected ? teal : ink),
        title: Text(label,
            style: TextStyle(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? teal : ink)),
        selected: selected,
        selectedTileColor: teal.withValues(alpha: 0.10),
        onTap: onTap,
      );

  Widget _drawer(Progress p) => Drawer(
        backgroundColor: sand,
        child: SafeArea(
          child: ListView(padding: EdgeInsets.zero, children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('إنجليزي نور',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: ink)),
                const SizedBox(height: 4),
                Text('مستواك: ${levelName(p.level)}',
                    style: const TextStyle(fontSize: 14, color: Colors.black54)),
              ]),
            ),
            const Divider(),
            _drawerItem(Icons.home_rounded, 'الرئيسية', () => _show('home'),
                selected: section == 'home'),
            _drawerItem(Icons.menu_book_rounded, 'الدروس', () => _show('lessons'),
                selected: section == 'lessons'),
            const Divider(),
            _drawerItem(Icons.refresh_rounded, 'المراجعة',
                () => _open(const ReviewScreen())),
            _drawerItem(Icons.bookmark_rounded, 'بنك الكلمات',
                () => _open(const VocabBankScreen())),
            _drawerItem(Icons.mic_rounded, 'الكلام', () => _open(const SpeakScreen())),
            _drawerItem(Icons.smart_toy_rounded, 'محادثة AI',
                () => _open(const AiChatScreen())),
            const Divider(),
            _drawerItem(Icons.fact_check_rounded, 'اختبار المستوى',
                () => _open(const AssessmentScreen())),
          ]),
        ),
      );

  Widget _homeBody(Progress p) {
    final next = nextUnit(p);
    Unit? firstOpen;
    for (final u in units) {
      if (!p.done.contains(u.id)) {
        firstOpen = u;
        break;
      }
    }
    final mine = p.level.isEmpty ? 'A1' : p.level;
    final inLevel = units.where((u) => u.level == mine).toList();
    final doneInLevel = inLevel.where((u) => p.done.contains(u.id)).length;
    final frac = inLevel.isEmpty ? 0.0 : doneInLevel / inLevel.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Color(0xFF4E8A7A), Color(0xFF7FB5A4)]),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [
              Text('أهلاً يا نور',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white)),
              SizedBox(width: 8),
              Icon(Icons.waving_hand_rounded, color: Colors.white, size: 22),
            ]),
            const SizedBox(height: 4),
            Text('مستواك: ${levelName(p.level)}',
                style: const TextStyle(fontSize: 15, color: Colors.white)),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: frac,
                minHeight: 10,
                key: const Key('level_progress'),
                backgroundColor: const Color(0x55103A30),
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            ),
            const SizedBox(height: 6),
            Row(children: [
              const Text('الدروس المكتملة في هذا المستوى:',
                  style: TextStyle(fontSize: 12, color: Colors.white)),
              const SizedBox(width: 6),
              Text('$doneInLevel / ${inLevel.length}',
                  key: const Key('level_fraction'),
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
            ]),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          _statChip('${p.streak}', 'يوم متواصل', icon: Icons.local_fire_department_rounded, valueKey: const Key('streak')),
          _statChip('\u2066${p.done.length} / ${units.length}\u2069', 'درس مكتمل'),
          _statChip('${p.mistakes.length}', 'خطأ للمراجعة'),
        ]),
        const SizedBox(height: 12),
        if (next != null)
          InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => UnitScreen(unit: next))),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFCFE6DC),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(children: [
                const Icon(Icons.play_circle_fill_rounded, color: teal, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('كمّل: ${next.titleAr}',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w700, color: ink)),
                    Text(next.titleEn,
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(fontSize: 13, color: Colors.black54)),
                  ]),
                ),
              ]),
            ),
          )
        else
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('ماشاء الله، خلصت كل الدروس المتاحة 👏 راجع أخطاءك وكلماتك كل يوم.'),
            ),
          ),
        if (next != null && firstOpen != null && firstOpen.id != next.id) ...[
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => UnitScreen(unit: firstOpen!))),
            child: Text('أو ابدأ من أول درس: ${firstOpen.titleAr}'),
          ),
        ],
        const SizedBox(height: 16),
        const Text('وصول سريع',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ink)),
        const SizedBox(height: 8),
        Row(children: [
          _quickTile(Icons.bookmark_rounded, 'كلمات', () => _push(const VocabBankScreen())),
          _quickTile(Icons.refresh_rounded, 'مراجعة', () => _push(const ReviewScreen())),
          _quickTile(Icons.mic_rounded, 'تكلّم', () => _push(const SpeakScreen())),
          _quickTile(Icons.smart_toy_rounded, 'AI', () => _push(const AiChatScreen())),
        ]),
      ],
    );
  }

  void _push(Widget screen) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));

  Widget _quickTile(IconData icon, String label, VoidCallback onTap) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE9E1DA)),
              ),
              child: Column(children: [
                Icon(icon, color: teal, size: 26),
                const SizedBox(height: 6),
                Text(label, style: const TextStyle(fontSize: 12, color: ink)),
              ]),
            ),
          ),
        ),
      );

  Widget _unitCard(Progress p, Unit u) => Card(
        child: ListTile(
          leading: Icon(
            p.done.contains(u.id) ? Icons.check_circle_rounded : Icons.circle_outlined,
            color: p.done.contains(u.id) ? teal : Colors.grey,
          ),
          title: Text(u.titleAr, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(u.titleEn,
              textDirection: TextDirection.ltr, textAlign: TextAlign.right),
          trailing: p.best[u.id] != null
              ? Text('${p.best[u.id]}%',
                  style: const TextStyle(color: teal, fontWeight: FontWeight.w700))
              : null,
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => UnitScreen(unit: u))),
        ),
      );

  String? _shown; // level currently shown in the lessons section

  Widget _lessonsBody(Progress p) {
    final mine = p.level.isEmpty ? 'A1' : p.level;
    final lvl = _shown ?? mine;
    final us = units.where((u) => u.level == lvl).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(spacing: 8, runSpacing: 4, children: [
          for (final l in kLevels)
            ChoiceChip(
              label: Text(l),
              selected: l == lvl,
              onSelected: (_) => setState(() => _shown = l),
            ),
        ]),
        const SizedBox(height: 8),
        Text(levelName(lvl) + (lvl == mine ? '  (مستواك)' : ''),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: ink)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => LevelVocabScreen(level: lvl))),
              icon: const Icon(Icons.translate_rounded),
              label: const Text('المفردات'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => LevelGrammarScreen(level: lvl))),
              icon: const Icon(Icons.rule_rounded),
              label: const Text('القواعد'),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        if (us.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('دروس المستوى ده لسه بتتكتب وهتظهر في نسخة جاية.'),
            ),
          )
        else
          for (final u in us) _unitCard(p, u),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = Progress.instance;
    return AnimatedBuilder(
      animation: p,
      builder: (ctx, _) => Scaffold(
        appBar: AppBar(title: Text(section == 'lessons' ? 'الدروس' : 'إنجليزي نور')),
        drawer: _drawer(p),
        body: section == 'lessons' ? _lessonsBody(p) : _homeBody(p),
      ),
    );
  }

  Widget _statChip(String value, String label, {IconData? icon, Key? valueKey}) => Expanded(
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          color: const Color(0xFFEAF3EF),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (icon != null) Icon(icon, size: 20, color: const Color(0xFFD9822B)),
                if (icon != null) const SizedBox(width: 4),
                Text(value,
                    key: valueKey,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w700, color: ink)),
              ]),
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
            ]),
          ),
        ),
      );
}
