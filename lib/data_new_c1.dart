import 'models.dart';

const unitsNewC1 = <Unit>[
  Unit(
    id: 'c1n01', level: 'C1', titleAr: 'قلب الجملة للتأكيد', titleEn: 'Inversion after negative adverbials',
    vocab: [
      Vocab('hardly', 'بالكاد', 'Hardly had we arrived when it began to rain.'),
      Vocab('rarely', 'نادرًا', 'Rarely do we see such talent.'),
      Vocab('seldom', 'قلما', 'Seldom has a film moved me so much.'),
      Vocab('scarcely', 'بالكاد', 'Scarcely had he spoken when she left.'),
      Vocab('under no circumstances', 'تحت أي ظرف', 'Under no circumstances should you open it.'),
      Vocab('not only', 'مش بس', 'Not only did he lie, but he also denied it.'),
      Vocab('no sooner', 'ما إن', 'No sooner had she left than he called.'),
      Vocab('rarely if ever', 'نادرًا إن حدث', 'He rarely, if ever, complains.'),
    ],
    grammar: Grammar('Inversion', 'بعد ظروف نفي زي hardly وrarely وnot only وno sooner بنقدّم المساعد قبل الفاعل: Hardly had we arrived when it rained. Not only did he lie... ده أسلوب رسمي وتأكيدي.', ['Hardly had we arrived when it began to rain.', 'Rarely do we see such talent.', 'Under no circumstances should you open the file.']),
    idioms: [
      Idiom('a blessing in disguise', 'نعمة في ثوب نقمة', 'Losing that job was a blessing in disguise.'),
      Idiom('the tip of the iceberg', 'قمة جبل الجليد', 'These complaints are only the tip of the iceberg.'),
    ],
    reading: Reading('Rarely does a start-up grow as fast as Nila\'s did. No sooner had she launched the app than thousands of users signed up. Not only did it attract investors, but it also won an industry award within a year. Under no circumstances, she insists, will she sell the company she built from nothing.', [
      Q(id: 'c1n01r1', type: 'mcq', promptAr: 'What happened as soon as Nila launched the app?', choices: ['Thousands of users signed up', 'She sold the company', 'She won an award'], answer: 'Thousands of users signed up', why: 'No sooner had she launched... than thousands signed up.'),
      Q(id: 'c1n01r2', type: 'mcq', promptAr: 'What is Nila\'s position on selling?', choices: ['She will not sell under any circumstances', 'She is considering it', 'She already sold'], answer: 'She will not sell under any circumstances', why: 'Under no circumstances will she sell.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Interviewer', 'How did the launch go?'),
      DialogueLine('Nila', 'Hardly had we gone live when the servers crashed.'),
      DialogueLine('Interviewer', 'And then?'),
      DialogueLine('Nila', 'Not only did we fix it in an hour, but we also gained new users.'),
    ], [
      Q(id: 'c1n01d1', type: 'mcq', promptAr: 'أي جملة صحيحة؟', choices: ['Hardly had we gone live when the servers crashed.', 'Hardly we had gone live when the servers crashed.', 'Hardly had gone we live when the servers crashed.'], answer: 'Hardly had we gone live when the servers crashed.', why: 'inversion: had + subject.'),
    ]),
    writing: Writing('أعد كتابة جملة بتأكيد رسمي.', 'Rarely have I seen such dedication. Not only was she punctual, but she was also well prepared.'),
    quiz: [
      Q(id: 'c1n01q1', type: 'mcq', promptAr: 'Rarely ___ such talent.', choices: ['do we see', 'we see', 'we do see'], answer: 'do we see', why: 'inversion بعد rarely.'),
      Q(id: 'c1n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['it', 'no', 'you', 'open', 'Under', 'should', 'circumstances'], answer: 'Under no circumstances should you open it', why: 'inversion.'),
      Q(id: 'c1n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: بالكاد (h...)', answer: 'hardly', accept: ['hardly', 'scarcely'], why: 'hardly/scarcely = بالكاد.'),
      Q(id: 'c1n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'seldom', choices: ['seldom', 'rarely', 'hardly'], answer: 'seldom', why: 'seldom = قلما.'),
      Q(id: 'c1n01q5', type: 'mcq', promptAr: 'No sooner had she left ___ he called.', choices: ['than', 'when', 'then'], answer: 'than', why: 'no sooner ... than.'),
      Q(id: 'c1n01q6', type: 'mcq', promptAr: 'Not only ___ he lie, but he also denied it.', choices: ['did', 'has', 'was'], answer: 'did', why: 'Not only did.'),
    ],
    speak: ['Hardly had we arrived when it began to rain.', 'Rarely do we see such talent.', 'Under no circumstances should you open it.'],
  ),
  Unit(
    id: 'c1n02', level: 'C1', titleAr: 'تركيز المعنى', titleEn: 'Cleft sentences and emphasis',
    vocab: [
      Vocab('what matters', 'اللي يهم', 'What matters is the result.'),
      Vocab('the reason why', 'السبب', 'The reason why I called is simple.'),
      Vocab('it was ... that', 'هو ... اللي', 'It was Sara who told me.'),
      Vocab('all I want', 'كل اللي عايزه', 'All I want is some peace.'),
      Vocab('the thing is', 'المشكلة إن', 'The thing is, I don\'t trust him.'),
      Vocab('precisely', 'بالظبط', 'That is precisely my point.'),
      Vocab('in fact', 'في الواقع', 'In fact, it was cheaper.'),
      Vocab('as a matter of fact', 'في الحقيقة', 'As a matter of fact, I agree.'),
    ],
    grammar: Grammar('Cleft sentences', 'عشان نركز على جزء بنستخدم It was ... that/who أو What ... is. مثلًا: It was Sara who told me. What I need is a rest.', ['It was Sara who told me.', 'What I need is a long holiday.', 'The reason why he left is still unclear.']),
    idioms: [
      Idiom('get to the point', 'ادخل في الموضوع', 'Please get to the point.'),
      Idiom('beat around the bush', 'يلف ويدور', 'Stop beating around the bush.'),
    ],
    reading: Reading('It was not the salary that made Hana accept the job. What really mattered to her was the team. "All I wanted was a place where I could learn," she explains. The reason why she stayed for years, in fact, was the culture of honest feedback.', [
      Q(id: 'c1n02r1', type: 'mcq', promptAr: 'What made Hana accept the job?', choices: ['The team', 'The salary', 'The location'], answer: 'The team', why: 'What really mattered was the team.'),
      Q(id: 'c1n02r2', type: 'mcq', promptAr: 'What kept her there for years?', choices: ['A culture of honest feedback', 'High pay', 'A big office'], answer: 'A culture of honest feedback', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Omar', 'Was it Ali who broke the vase?'),
      DialogueLine('Dina', 'No, it was the cat that knocked it over.'),
      DialogueLine('Omar', 'What bothers me is that nobody told me.'),
      DialogueLine('Dina', 'All I can say is sorry.'),
    ], [
      Q(id: 'c1n02d1', type: 'mcq', promptAr: 'للتركيز على الفاعل:', choices: ['It was the cat that knocked it over.', 'It the cat was that knocked it.', 'Was it cat that the knocked it.'], answer: 'It was the cat that knocked it over.', why: 'It was ... that.'),
    ]),
    writing: Writing('اكتب جملتين بتركيز.', 'It was my mother who taught me patience. What I value most is honesty.'),
    quiz: [
      Q(id: 'c1n02q1', type: 'mcq', promptAr: '___ I need is a long holiday.', choices: ['What', 'That', 'Which'], answer: 'What', why: 'What I need is.'),
      Q(id: 'c1n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['was', 'It', 'Sara', 'me', 'who', 'told'], answer: 'It was Sara who told me', why: 'cleft.'),
      Q(id: 'c1n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: بالظبط', answer: 'precisely', accept: ['precisely', 'exactly'], why: 'بالظبط = precisely.'),
      Q(id: 'c1n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'matters', choices: ['matters', 'matter', 'mattered'], answer: 'matters', why: 'matters = يهم.'),
      Q(id: 'c1n02q5', type: 'mcq', promptAr: 'It was the noise ___ woke me up.', choices: ['that', 'what', 'who'], answer: 'that', why: 'It was ... that.'),
      Q(id: 'c1n02q6', type: 'mcq', promptAr: 'All I want ___ some peace.', choices: ['is', 'are', 'be'], answer: 'is', why: 'All I want is.'),
    ],
    speak: ['It was Sara who told me.', 'What I need is a long holiday.', 'That is precisely my point.'],
  ),
  Unit(
    id: 'c1n03', level: 'C1', titleAr: 'كان لازم وماعملتش', titleEn: 'Modals in the past',
    vocab: [
      Vocab('should have', 'كان المفروض', 'You should have called me.'),
      Vocab('needn\'t have', 'ماكانش لازم', 'You needn\'t have come.'),
      Vocab('can\'t have', 'مستحيل يكون', 'He can\'t have forgotten.'),
      Vocab('may have', 'يمكن يكون', 'She may have missed the bus.'),
      Vocab('must have', 'أكيد كان', 'They must have left early.'),
      Vocab('could have', 'كان ممكن', 'We could have won.'),
      Vocab('ought to have', 'كان ينبغي', 'You ought to have apologised.'),
      Vocab('reproach', 'لوم', 'His voice carried reproach.'),
    ],
    grammar: Grammar('Modals in the past', 'should have + III لوم أو ندم. needn\'t have + III عملت حاجة مش لازم. must have / can\'t have / may have لاستنتاج الماضي.', ['You should have told me.', 'You needn\'t have bought a gift.', 'He can\'t have left already.']),
    idioms: [
      Idiom('water under the bridge', 'انتهى الأمر', 'Forget it. It\'s water under the bridge.'),
      Idiom('too little, too late', 'متأخر جدًا', 'Their apology was too little, too late.'),
    ],
    reading: Reading('The meeting had already started when Fadi arrived. "You should have set an alarm," his manager said. "You needn\'t have rushed, though. We only began five minutes ago." Fadi thought he might have misread the email. His colleague said, "You can\'t have read it properly. It said nine, not ten."', [
      Q(id: 'c1n03r1', type: 'mcq', promptAr: 'What does the manager say Fadi should have done?', choices: ['Set an alarm', 'Called earlier', 'Prepared a report'], answer: 'Set an alarm', why: 'النص.'),
      Q(id: 'c1n03r2', type: 'mcq', promptAr: 'What does the colleague conclude?', choices: ['Fadi did not read the email properly', 'Fadi was ill', 'The email was wrong'], answer: 'Fadi did not read the email properly', why: 'can\'t have read it properly.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Hala', 'You should have told me about the delay.'),
      DialogueLine('Tarek', 'I know. I should have called.'),
      DialogueLine('Hala', 'You needn\'t have apologised so many times.'),
      DialogueLine('Tarek', 'He must have been very angry.'),
    ], [
      Q(id: 'c1n03d1', type: 'mcq', promptAr: 'ماكانش لازم تعمل ده:', choices: ['You needn\'t have come.', 'You didn\'t need have come.', 'You needn\'t came.'], answer: 'You needn\'t have come.', why: 'needn\'t have + III.'),
    ]),
    writing: Writing('اكتب جملتين لوم/استنتاج.', 'You should have called me. He must have forgotten about the meeting.'),
    quiz: [
      Q(id: 'c1n03q1', type: 'mcq', promptAr: 'You ___ told me. I was worried. (لوم)', choices: ['should have', 'must', 'would'], answer: 'should have', why: 'should have + III.'),
      Q(id: 'c1n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['left', 'He', 'already', 'can\'t', 'have'], answer: 'He can\'t have left already', why: 'استنتاج سلبي.'),
      Q(id: 'c1n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: لوم (r...)', answer: 'reproach', accept: ['reproach'], why: 'لوم = reproach.'),
      Q(id: 'c1n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'apologised', choices: ['apologised', 'apologise', 'apology'], answer: 'apologised', why: 'apologised = اعتذر.'),
      Q(id: 'c1n03q5', type: 'mcq', promptAr: 'You ___ have bought a gift. It wasn\'t necessary.', choices: ['needn\'t', 'shouldn\'t to', 'mustn\'t to'], answer: 'needn\'t', why: 'needn\'t have.'),
      Q(id: 'c1n03q6', type: 'mcq', promptAr: 'She ___ have missed the bus. She is late.', choices: ['may', 'must to', 'shall'], answer: 'may', why: 'may have + III.'),
    ],
    speak: ['You should have told me.', 'You needn\'t have bought a gift.', 'He can\'t have left already.'],
  ),
  Unit(
    id: 'c1n04', level: 'C1', titleAr: 'كلام رسمي وحذر', titleEn: 'Hedging and formal register',
    vocab: [
      Vocab('tend to', 'بيميل إن', 'People tend to underestimate risk.'),
      Vocab('appear to', 'يبدو إن', 'Prices appear to be rising.'),
      Vocab('it is widely believed', 'معتقد على نطاق واسع', 'It is widely believed that sleep helps.'),
      Vocab('arguably', 'ممكن نقول', 'Arguably, this is the best novel.'),
      Vocab('to some extent', 'لحد ما', 'To some extent, I agree.'),
      Vocab('presumably', 'على الأرجح', 'Presumably, he is aware.'),
      Vocab('in my view', 'من وجهة نظري', 'In my view, it is too early.'),
      Vocab('on the whole', 'عمومًا', 'On the whole, the plan works.'),
    ],
    grammar: Grammar('Hedging', 'في الكتابة الأكاديمية والرسمية بنخفف الجزم عشان نبان حذرين: appears to, tends to, it is widely believed that, arguably. بدل ما نقول Prices are rising نقول Prices appear to be rising.', ['Prices appear to be rising.', 'It is widely believed that exercise improves memory.', 'Arguably, this is the best solution.']),
    idioms: [
      Idiom('read between the lines', 'يفهم ما بين السطور', 'You have to read between the lines.'),
      Idiom('take with a pinch of salt', 'ياخده بحذر', 'Take his claims with a pinch of salt.'),
    ],
    reading: Reading('Studies suggest that remote work may improve productivity, but the evidence is mixed. Employees tend to report greater satisfaction, although managers appear to be less convinced. Arguably, the answer depends on the type of work. On the whole, it seems that flexibility, rather than location, is what matters most.', [
      Q(id: 'c1n04r1', type: 'mcq', promptAr: 'What does the text say about the evidence?', choices: ['It is mixed', 'It is conclusive', 'It does not exist'], answer: 'It is mixed', why: 'النص.'),
      Q(id: 'c1n04r2', type: 'mcq', promptAr: 'What matters most according to the text?', choices: ['Flexibility', 'Location', 'Salary'], answer: 'Flexibility', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Prof', 'How reliable is the data?'),
      DialogueLine('Student', 'To some extent, it is reliable.'),
      DialogueLine('Prof', 'Can we generalise?'),
      DialogueLine('Student', 'Arguably not, since the sample appears to be small.'),
    ], [
      Q(id: 'c1n04d1', type: 'mcq', promptAr: 'لتخفيف الجزم:', choices: ['The sample appears to be small.', 'The sample is surely small.', 'The sample small appear.'], answer: 'The sample appears to be small.', why: 'appears to be.'),
    ]),
    writing: Writing('أعد صياغة جملة بحذر.', 'Prices appear to be rising. It is widely believed that interest rates will fall.'),
    quiz: [
      Q(id: 'c1n04q1', type: 'mcq', promptAr: 'Prices ___ to be rising.', choices: ['appear', 'appears', 'appearing'], answer: 'appear', why: 'prices جمع.'),
      Q(id: 'c1n04q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['is', 'believed', 'widely', 'helps', 'It', 'that', 'exercise'], answer: 'It is widely believed that exercise helps', why: 'hedging.'),
      Q(id: 'c1n04q3', type: 'type', promptAr: 'اكتب بالإنجليزي: ممكن نقول (a...)', answer: 'arguably', accept: ['arguably'], why: 'arguably.'),
      Q(id: 'c1n04q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'presumably', choices: ['presumably', 'arguably', 'precisely'], answer: 'presumably', why: 'presumably = على الأرجح.'),
      Q(id: 'c1n04q5', type: 'mcq', promptAr: 'People ___ to underestimate risk.', choices: ['tend', 'tends', 'tending'], answer: 'tend', why: 'people جمع.'),
      Q(id: 'c1n04q6', type: 'mcq', promptAr: '___, the plan works. (عمومًا)', choices: ['On the whole', 'At first', 'By contrast'], answer: 'On the whole', why: 'on the whole.'),
    ],
    speak: ['Prices appear to be rising.', 'Arguably, this is the best solution.', 'On the whole, the plan works.'],
  ),
];
