import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'util.dart';
import 'screens_extra.dart' show openYouglish;

String _youglishHtml(String word) => '''
<!DOCTYPE html>
<html>
<head>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
  body { margin:0; background:#f4efec; }
  #widget-1 { margin: 8px auto; }
  #status { padding:12px; color:#585254; font-size:14px; text-align:center; }
</style>
</head>
<body>
<div id="status">جاري تحميل المقاطع...</div>
<div id="widget-1"></div>
<script>
  var widget;
  var word = ${jsonEncode(word)};
  function onYouglishAPIReady(){
    widget = new YG.Widget("widget-1", {
      width: Math.min(window.innerWidth - 16, 640),
      components: 255,
      events: { 'onFetchDone': function(e){
        document.getElementById('status').textContent =
          (e.totalResult === 0) ? 'لا توجد مقاطع لهذه الكلمة' : '';
      } }
    });
    widget.fetch(word, "english");
  }
  var tag = document.createElement('script');
  tag.src = "https://youglish.com/public/emb/widget.js";
  tag.onerror = function(){ document.getElementById('status').textContent = 'LOAD_ERROR'; };
  document.body.appendChild(tag);
  setTimeout(function(){
    if (!widget) document.getElementById('status').textContent = 'LOAD_ERROR';
  }, 20000);
</script>
</body>
</html>
''';

class VocabVideoScreen extends StatefulWidget {
  final String word;
  const VocabVideoScreen({super.key, required this.word});
  @override
  State<VocabVideoScreen> createState() => _VocabVideoScreenState();
}

class _VocabVideoScreenState extends State<VocabVideoScreen> {
  late final WebViewController controller;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onWebResourceError: (e) {
          if (e.isForMainFrame ?? true) {
            if (mounted) setState(() => failed = true);
          }
        },
      ))
      ..loadHtmlString(_youglishHtml(widget.word));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('«${widget.word}» في فيديوهات حقيقية')),
      body: Column(children: [
        if (failed)
          Container(
            width: double.infinity,
            color: wrong.withOpacity(0.1),
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              const Text('المقاطع مش اتحملت جوه التطبيق — غالبًا محتاجة إنترنت أقوى أو نسخة أندرويد أحدث.',
                  style: TextStyle(fontSize: 13), textAlign: TextAlign.center),
              TextButton(
                onPressed: () => openYouglish(widget.word),
                child: const Text('افتحها في المتصفح بدلًا من ذلك'),
              ),
            ]),
          ),
        Expanded(child: WebViewWidget(controller: controller)),
        const Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            'مقاطع من YouGlish / YouTube — محتاجة إنترنت وتستهلك باقة.',
            style: TextStyle(fontSize: 11, color: Colors.black45),
            textAlign: TextAlign.center,
          ),
        ),
      ]),
    );
  }
}
