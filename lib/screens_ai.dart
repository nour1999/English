import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart';
import 'models.dart';
import 'util.dart';

/// AI conversation partner powered by the user's own free-tier Gemini key.
/// The key lives only in the device secure storage (Android Keystore backed),
/// is never embedded in the app and never sent anywhere except Google's API.
class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});
  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  static const _store = FlutterSecureStorage();
  static const defaultModel = 'gemini-3.5-flash-lite';

  String? apiKey;
  String model = defaultModel;
  bool loading = true;
  bool sending = false;
  bool speakReplies = true;

  final msgs = <({bool me, String text})>[];
  final input = TextEditingController();
  final keyField = TextEditingController();
  final modelField = TextEditingController();
  final speech = SpeechToText();
  bool speechReady = false;
  bool listening = false;

  @override
  void initState() {
    super.initState();
    () async {
      String? k, m;
      try {
        k = await _store.read(key: 'gemini_api_key');
        m = await _store.read(key: 'gemini_model');
      } catch (_) {}
      try {
        speechReady = await speech.initialize();
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        apiKey = (k == null || k.isEmpty) ? null : k;
        model = (m == null || m.isEmpty) ? defaultModel : m;
        modelField.text = model;
        loading = false;
      });
    }();
  }

  Future<void> saveKey() async {
    final k = keyField.text.trim();
    final m = modelField.text.trim().isEmpty ? defaultModel : modelField.text.trim();
    if (k.isEmpty) return;
    try {
      await _store.write(key: 'gemini_api_key', value: k);
      await _store.write(key: 'gemini_model', value: m);
    } catch (_) {}
    setState(() {
      apiKey = k;
      model = m;
    });
  }

  Future<void> removeKey() async {
    try {
      await _store.delete(key: 'gemini_api_key');
    } catch (_) {}
    setState(() {
      apiKey = null;
      msgs.clear();
    });
  }

  static const _guide = {
    'A1': 'Use very short, simple sentences and the most common 500 words. Present simple mostly. Speak slowly and ask easy questions.',
    'A2': 'Use simple sentences and everyday words. Present, past and going to. Ask about daily life, family, work and plans.',
    'B1': 'Use clear everyday English with some phrasal verbs. Talk about experiences, opinions, travel and plans. Mix tenses naturally.',
    'B2': 'Use natural English with idioms and complex sentences. Discuss news, work, abstract topics and hypotheticals.',
    'C1': 'Use rich, fluent English with nuanced vocabulary, collocations and idioms. Discuss complex or abstract topics and ask him to justify opinions.',
    'C2': 'Use sophisticated, native-like English with subtle register, idioms and humour. Challenge him with debate, precision and style.',
  };

  String systemPrompt() {
    final lvl = Progress.instance.level.isEmpty ? 'A1' : Progress.instance.level;
    final guide = _guide[lvl] ?? _guide['A1']!;
    return 'You are a friendly English conversation partner for an Egyptian Arabic '
        'speaker learning English. His CEFR level is $lvl. $guide '
        'Keep every reply under 40 words. '
        'If he makes a grammar or vocabulary mistake, first reply naturally, '
        'then add one short correction line in Egyptian Arabic starting with "تصحيح:". '
        'Never correct more than one mistake per turn. Be encouraging.';
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty || sending) return;
    setState(() {
      sending = true;
      msgs.add((me: true, text: text));
      input.clear();
    });
    try {
      final history = msgs
          .map((e) => {
                'role': e.me ? 'user' : 'model',
                'parts': [
                  {'text': e.text}
                ]
              })
          .toList();
      final res = await http
          .post(
            Uri.parse(
                'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent'),
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': apiKey!,
            },
            body: jsonEncode({
              'system_instruction': {
                'parts': [
                  {'text': systemPrompt()}
                ]
              },
              'contents': history,
              'generationConfig': {'temperature': 0.7, 'maxOutputTokens': 300},
            }),
          )
          .timeout(const Duration(seconds: 30));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final parts = data['candidates']?[0]?['content']?['parts'] as List?;
        final reply = parts == null || parts.isEmpty
            ? ''
            : parts.map((p) => p['text'] ?? '').join().trim();
        setState(() => msgs.add((me: false, text: reply.isEmpty ? '...' : reply)));
        if (speakReplies && reply.isNotEmpty) say(reply);
      } else if (res.statusCode == 429) {
        setState(() => msgs.add((
              me: false,
              text: 'وصلت لحد الاستخدام المجاني مؤقتًا. استنى دقيقة أو جرب بكرة، الحد بيتجدد لوحده. 🕐'
            )));
      } else if (res.statusCode == 404) {
        setState(() => msgs.add((
              me: false,
              text: 'الموديل ده مش متاح لمفتاحك. غيّر اسم الموديل من الإعدادات لموديل متاح في خطتك المجانية، ومتفعّلش أي دفع. ⚙️'
            )));
      } else if (res.statusCode == 400 || res.statusCode == 403) {
        setState(() => msgs.add((
              me: false,
              text: 'في مشكلة في المفتاح أو اسم الموديل. راجعهم من الإعدادات تحت. ⚙️'
            )));
      } else {
        setState(() => msgs.add((
              me: false,
              text: 'مفيش رد دلوقتي. اتأكد من النت وجرب تاني. 🔄'
            )));
      }
    } catch (_) {
      setState(() => msgs.add((
            me: false,
            text: 'مفيش اتصال بالخدمة دلوقتي. اتأكد من النت وجرب تاني. 🔄'
          )));
    }
    if (mounted) setState(() => sending = false);
  }

  Future<void> mic() async {
    if (!speechReady) {
      setState(() => msgs.add((
            me: false,
            text: 'التعرف على الصوت مش متاح على الجهاز دلوقتي، اكتب بدل ما تتكلم. ✍️'
          )));
      return;
    }
    if (listening) {
      speech.stop();
      setState(() => listening = false);
      return;
    }
    setState(() => listening = true);
    try {
      await speech.listen(
        localeId: 'en_US',
        onResult: (r) {
          input.text = r.recognizedWords;
          if (r.finalResult) setState(() => listening = false);
        },
      );
    } catch (_) {
      setState(() => listening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (apiKey == null) return setupView();
    return chatView();
  }

  Widget setupView() {
    return Scaffold(
      appBar: AppBar(title: const Text('إعداد المحادثة الذكية')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('خطوة واحدة وتشتغل المحادثة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        const Text(
            'المحادثة الذكية بتشتغل بمفتاح API بتعمله انت من حساب جوجل بتاعك. '
            'التطبيق بيحفظ المفتاح في التخزين الآمن بتاع الموبايل وبيبعته لجوجل بس مع طلبات المحادثة. '
            'لو جوجل طلبت منك تفعيل فواتير أو دفع في أي خطوة، وقّف ومتفعّلش حاجة، واستخدم المحادثة لما يتوفر مفتاح مجاني.',
            style: TextStyle(height: 1.7)),
        const SizedBox(height: 10),
        const Text('1) افتح موقع Google AI Studio: aistudio.google.com\n'
            '2) سجل دخول بحساب جوجل بتاعك واضغط Get API key ثم Create API key\n'
            '3) اعمل نسخ للمفتاح والصقه هنا',
            style: TextStyle(height: 1.8)),
        const SizedBox(height: 6),
        const Text(
            'شروط جوجل (حسب الخطة اللي عندك) ممكن تسمح باستخدام محتوى المحادثات لتحسين منتجاتها، فبلاش تكتب معلومات شخصية حساسة هنا.',
            style: TextStyle(height: 1.7, color: Colors.black54, fontSize: 13)),
        const SizedBox(height: 14),
        TextField(
          controller: keyField,
          obscureText: true,
          textDirection: TextDirection.ltr,
          decoration: const InputDecoration(
            labelText: 'API key',
            hintText: 'AIza...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: modelField..text = model,
          textDirection: TextDirection.ltr,
          decoration: const InputDecoration(
            labelText: 'اسم الموديل (لو ظهر إنه مش متاح، اختار اسم موديل متاح لمفتاحك في AI Studio)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        FilledButton.icon(
          style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              textStyle: const TextStyle(
                  fontSize: 16, fontFamilyFallback: ['NotoNaskh', 'Roboto'])),
          onPressed: saveKey,
          icon: const Icon(Icons.key_rounded),
          label: const Text('احفظ وابدأ المحادثة'),
        ),
      ]),
    );
  }

  Widget chatView() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('محادثة إنجليزي'),
        actions: [
          IconButton(
            tooltip: speakReplies ? 'اقفل صوت الردود' : 'شغل صوت الردود',
            icon: Icon(speakReplies
                ? Icons.volume_up_rounded
                : Icons.volume_off_rounded),
            onPressed: () => setState(() => speakReplies = !speakReplies),
          ),
          IconButton(
            tooltip: 'امسح المفتاح',
            icon: const Icon(Icons.key_off_rounded),
            onPressed: removeKey,
          ),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: msgs.isEmpty
              ? const Center(
                  child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                      'ابدأ بأي جملة إنجليزي، وهو هيرد عليك ويصححلك غلطة واحدة كل مرة. '
                      'تقدر تكتب أو تتكلم بالمايك. 🎙️',
                      textAlign: TextAlign.center,
                      style: TextStyle(height: 1.8, fontSize: 15)),
                ))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: msgs.length,
                  itemBuilder: (ctx, i) {
                    final m = msgs[i];
                    return Align(
                      alignment: m.me
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        constraints: const BoxConstraints(maxWidth: 300),
                        decoration: BoxDecoration(
                          color: m.me ? teal : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: m.me ? teal : Colors.black12),
                        ),
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(m.text,
                              style: TextStyle(
                                  height: 1.5,
                                  color:
                                      m.me ? Colors.white : Colors.black87)),
                        ),
                      ),
                    );
                  },
                ),
        ),
        if (sending) const LinearProgressIndicator(minHeight: 3),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(children: [
              IconButton(
                tooltip: 'اتكلم',
                icon: Icon(listening ? Icons.mic : Icons.mic_none_rounded,
                    color: listening ? Colors.red : teal),
                onPressed: mic,
              ),
              Expanded(
                child: TextField(
                  controller: input,
                  textDirection: TextDirection.ltr,
                  decoration: const InputDecoration(
                    hintText: 'Type in English...',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onSubmitted: (_) => send(),
                ),
              ),
              IconButton(
                tooltip: 'ابعت',
                icon: const Icon(Icons.send_rounded, color: teal),
                onPressed: send,
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
