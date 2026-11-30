import 'models.dart';

const unitsNewB1 = <Unit>[
  Unit(
    id: 'b1n01', level: 'B1', titleAr: 'لو كنت مكانك', titleEn: 'Second conditional',
    vocab: [
      Vocab('imagine', 'يتخيل', 'Imagine you won a million pounds.'),
      Vocab('win', 'يكسب', 'If I won the lottery, I would travel.'),
      Vocab('afford', 'يقدر ماديًا', 'I cannot afford a new car.'),
      Vocab('own', 'يمتلك', 'If I owned a house, I would paint it.'),
      Vocab('wish', 'يتمنى', 'I wish I had more time.'),
      Vocab('advice', 'نصيحة', 'If I were you, I would apologise.'),
      Vocab('regret', 'يندم', 'I do not regret my choice.'),
      Vocab('career', 'مسار مهني', 'He changed his career at forty.'),
    ],
    grammar: Grammar('Second conditional', 'If + past simple، would + فعل. لحاجة مش حقيقية أو غير محتملة دلوقتي. مع I/he/she بنقول were في الرسمي: If I were you.', ['If I won the lottery, I would travel.', 'If I were you, I would call him.', 'What would you do if you lost your job?']),
    idioms: [
      Idiom('if I were in your shoes', 'لو كنت مكانك', 'If I were in your shoes, I would accept.'),
      Idiom('the sky is the limit', 'مفيش حدود', 'With this idea, the sky is the limit.'),
    ],
    reading: Reading('Nour often imagines a different life. "If I had more money, I would buy a small boat and travel around the coast," he says. "If I lived near the sea, I would wake up early every day." His sister laughs. "If you really wanted that, you would save money." Nour thinks she is right.', [
      Q(id: 'b1n01r1', type: 'mcq', promptAr: 'What would Nour buy with more money?', choices: ['A small boat', 'A big house', 'A car'], answer: 'A small boat', why: 'النص.'),
      Q(id: 'b1n01r2', type: 'mcq', promptAr: 'What does his sister say?', choices: ['He would save money if he really wanted it', 'He should move now', 'He is rich'], answer: 'He would save money if he really wanted it', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Dina', 'What would you do if you won a million pounds?'),
      DialogueLine('Nour', 'I would buy a boat. And you?'),
      DialogueLine('Dina', 'I would travel the world.'),
      DialogueLine('Nour', 'If I were you, I would start saving now.'),
    ], [
      Q(id: 'b1n01d1', type: 'mcq', promptAr: 'الجملة الصح:', choices: ['If I were you, I would start saving.', 'If I am you, I will start saving.', 'If I was you, I would to start.'], answer: 'If I were you, I would start saving.', why: 'If I were you للنصيحة.'),
    ]),
    writing: Writing('اكتب 3 جمل عن "لو كان عندي..."', 'If I had more time, I would learn French. If I lived abroad, I would miss my family. If I were rich, I would help people.'),
    quiz: [
      Q(id: 'b1n01q1', type: 'mcq', promptAr: 'If I ___ rich, I would travel.', choices: ['were', 'am', 'will be'], answer: 'were', why: 'If + past: were.'),
      Q(id: 'b1n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['if', 'do', 'lost', 'your', 'What', 'you', 'would', 'you', 'job'], answer: 'What would you do if you lost your job', why: 'second conditional.'),
      Q(id: 'b1n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: يتخيل', answer: 'imagine', accept: ['imagine'], why: 'يتخيل = imagine.'),
      Q(id: 'b1n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'afford', choices: ['afford', 'advice', 'regret'], answer: 'afford', why: 'afford = يقدر ماديًا.'),
      Q(id: 'b1n01q5', type: 'mcq', promptAr: 'If I had a car, I ___ drive to work.', choices: ['would', 'will', 'did'], answer: 'would', why: 'would + فعل.'),
      Q(id: 'b1n01q6', type: 'mcq', promptAr: 'If I ___ you, I would apologise.', choices: ['were', 'be', 'am being'], answer: 'were', why: 'If I were you.'),
    ],
    speak: ['If I won the lottery, I would travel.', 'If I were you, I would call him.', 'What would you do?'],
  ),
  Unit(
    id: 'b1n02', level: 'B1', titleAr: 'قبل ما يحصل', titleEn: 'Past perfect',
    vocab: [
      Vocab('already', 'بالفعل', 'When I arrived, he had already left.'),
      Vocab('by the time', 'لما', 'By the time we got there, the film had started.'),
      Vocab('after', 'بعد', 'After she had eaten, she went out.'),
      Vocab('before', 'قبل', 'He had finished before noon.'),
      Vocab('realise', 'يدرك', 'I realised I had forgotten my keys.'),
      Vocab('forget', 'ينسى', 'I had forgotten the date.'),
      Vocab('miss', 'يفوت', 'We missed the train.'),
      Vocab('lucky', 'محظوظ', 'He was lucky to catch the last bus.'),
    ],
    grammar: Grammar('Past perfect', 'had + التصريف الثالث لحدث حصل قبل حدث تاني في الماضي. When I arrived, the film had started.', ['The film had started when we arrived.', 'She had already left.', 'I realised I had forgotten my passport.']),
    idioms: [
      Idiom('better late than never', 'أحسن متأخر', 'We got there late, but better late than never.'),
      Idiom('miss the boat', 'يفوّت الفرصة', 'He missed the boat on that deal.'),
    ],
    reading: Reading('Last Friday, Mazen arrived at the station at nine. By the time he got there, the train had already left. He had forgotten his phone at home, so he could not call anyone. He waited two hours for the next train. When he arrived, his friends had already started the meeting.', [
      Q(id: 'b1n02r1', type: 'mcq', promptAr: 'What had happened when Mazen arrived at the station?', choices: ['The train had left', 'The train was late', 'The station was closed'], answer: 'The train had left', why: 'النص.'),
      Q(id: 'b1n02r2', type: 'mcq', promptAr: 'Why could he not call anyone?', choices: ['He had forgotten his phone', 'His phone was broken', 'He had no friends'], answer: 'He had forgotten his phone', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Mazen', 'Sorry I am late. I missed the train.'),
      DialogueLine('Lea', 'We had already started when you called.'),
      DialogueLine('Mazen', 'I had forgotten my phone.'),
      DialogueLine('Lea', 'Do not worry. Sit down.'),
    ], [
      Q(id: 'b1n02d1', type: 'mcq', promptAr: 'أي جملة بتقول إن القطر مشي قبل ما توصل؟', choices: ['The train had left when I arrived.', 'The train left had when I arrived.', 'The train has left when I arrived.'], answer: 'The train had left when I arrived.', why: 'had + III.'),
    ]),
    writing: Writing('اكتب عن يوم حصل فيه تأخير.', 'When I arrived, the shop had already closed. I had forgotten my wallet too.'),
    quiz: [
      Q(id: 'b1n02q1', type: 'mcq', promptAr: 'When we arrived, the film ___ started.', choices: ['had', 'has', 'was'], answer: 'had', why: 'past perfect.'),
      Q(id: 'b1n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['when', 'had', 'She', 'arrived', 'I', 'already', 'left'], answer: 'She had already left when I arrived', why: 'past perfect.'),
      Q(id: 'b1n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: يدرك', answer: 'realise', accept: ['realise', 'realize'], why: 'يدرك = realise.'),
      Q(id: 'b1n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'forgotten', choices: ['forgotten', 'forget', 'forgot'], answer: 'forgotten', why: 'forgotten = التصريف الثالث.'),
      Q(id: 'b1n02q5', type: 'mcq', promptAr: 'I ___ eaten before I left.', choices: ['had', 'have', 'did'], answer: 'had', why: 'had + III.'),
      Q(id: 'b1n02q6', type: 'mcq', promptAr: 'By the time he came, we ___ finished.', choices: ['had', 'have', 'will'], answer: 'had', why: 'by the time + past perfect.'),
    ],
    speak: ['The train had already left.', 'I had forgotten my passport.', 'She had already left.'],
  ),
  Unit(
    id: 'b1n03', level: 'B1', titleAr: 'بقالي كام وأنا...', titleEn: 'Present perfect continuous',
    vocab: [
      Vocab('for', 'لمدة', 'I have lived here for ten years.'),
      Vocab('since', 'منذ', 'I have worked here since 2020.'),
      Vocab('lately', 'مؤخرًا', 'I have been tired lately.'),
      Vocab('all day', 'طول اليوم', 'It has been raining all day.'),
      Vocab('improve', 'يتحسن', 'My English has improved.'),
      Vocab('practise', 'يتمرن', 'I have been practising every day.'),
      Vocab('waiting', 'منتظر', 'I have been waiting for an hour.'),
      Vocab('recently', 'مؤخرًا', 'I have recently moved.'),
    ],
    grammar: Grammar('Present perfect continuous', 'have/has + been + ing. لحاجة بدأت في الماضي ولسه مستمرة أو آثارها ظاهرة. بنستخدم for مع المدة وsince مع نقطة البداية.', ['I have been studying for two hours.', 'She has been working here since 2020.', 'It has been raining all day.']),
    idioms: [
      Idiom('burn the midnight oil', 'يسهر على الشغل', 'I have been burning the midnight oil.'),
      Idiom('hang in there', 'اصبر', 'Hang in there!'),
    ],
    reading: Reading('Yasmin has been learning English for three years. She has been studying every evening since January. Lately she has been watching films without subtitles. "It has been hard," she says, "but my listening has improved a lot."', [
      Q(id: 'b1n03r1', type: 'mcq', promptAr: 'How long has Yasmin been learning English?', choices: ['Three years', 'Three months', 'One year'], answer: 'Three years', why: 'النص.'),
      Q(id: 'b1n03r2', type: 'mcq', promptAr: 'What has she been doing lately?', choices: ['Watching films without subtitles', 'Reading novels', 'Writing emails'], answer: 'Watching films without subtitles', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Sam', 'You look tired.'),
      DialogueLine('Yasmin', 'I have been studying all day.'),
      DialogueLine('Sam', 'How long have you been studying?'),
      DialogueLine('Yasmin', 'Since eight this morning.'),
    ], [
      Q(id: 'b1n03d1', type: 'mcq', promptAr: 'ترد على How long have you been studying؟', choices: ['Since eight this morning.', 'From eight morning.', 'Since eight o\'clock ago.'], answer: 'Since eight this morning.', why: 'since + نقطة بداية.'),
    ]),
    writing: Writing('اكتب عن حاجة بتعملها من فترة.', 'I have been learning English for two years. I have been studying every evening since March.'),
    quiz: [
      Q(id: 'b1n03q1', type: 'mcq', promptAr: 'She has been working here ___ 2020.', choices: ['since', 'for', 'from'], answer: 'since', why: 'since + سنة.'),
      Q(id: 'b1n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['I', 'hour', 'been', 'an', 'waiting', 'for', 'have'], answer: 'I have been waiting for an hour', why: 'present perfect continuous.'),
      Q(id: 'b1n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: مؤخرًا (l...)', answer: 'lately', accept: ['lately', 'recently'], why: 'مؤخرًا = lately.'),
      Q(id: 'b1n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'improve', choices: ['improve', 'practise', 'waiting'], answer: 'improve', why: 'improve = يتحسن.'),
      Q(id: 'b1n03q5', type: 'mcq', promptAr: 'I have lived here ___ ten years.', choices: ['for', 'since', 'at'], answer: 'for', why: 'for + مدة.'),
      Q(id: 'b1n03q6', type: 'mcq', promptAr: 'It ___ been raining all day.', choices: ['has', 'have', 'is'], answer: 'has', why: 'it + has.'),
    ],
    speak: ['I have been studying for two hours.', 'It has been raining all day.', 'I have worked here since 2020.'],
  ),
  Unit(
    id: 'b1n04', level: 'B1', titleAr: 'اتعمل واتقال', titleEn: 'Passive voice (simple)',
    vocab: [
      Vocab('build', 'يبني', 'The bridge was built in 1998.'),
      Vocab('make', 'يصنع', 'These shoes are made in Italy.'),
      Vocab('invent', 'يخترع', 'The telephone was invented by Bell.'),
      Vocab('discover', 'يكتشف', 'The mistake was discovered later.'),
      Vocab('repair', 'يصلح', 'My car is being repaired.'),
      Vocab('deliver', 'يوصّل', 'The parcel was delivered yesterday.'),
      Vocab('by', 'بواسطة', 'The book was written by a famous author.'),
      Vocab('product', 'منتج', 'This product is sold worldwide.'),
    ],
    grammar: Grammar('Simple passive', 'be + التصريف الثالث لما الفاعل مش مهم أو مجهول. The room is cleaned every day. The bridge was built in 1998. نضيف by لو عايزين نذكر الفاعل.', ['English is spoken all over the world.', 'The parcel was delivered yesterday.', 'The room is cleaned every day.']),
    idioms: [
      Idiom('the ball is in your court', 'القرار عليك', 'I gave you the facts. The ball is in your court.'),
      Idiom('what is done is done', 'اللي حصل حصل', 'Let us move on. What is done is done.'),
    ],
    reading: Reading('The Pyramids of Giza were built more than four thousand years ago. They are visited by millions of people every year. The Great Pyramid was made of limestone blocks. Many questions about how it was built are still discussed today.', [
      Q(id: 'b1n04r1', type: 'mcq', promptAr: 'How long ago were the Pyramids built?', choices: ['More than 4,000 years', 'About 400 years', 'About 40 years'], answer: 'More than 4,000 years', why: 'النص.'),
      Q(id: 'b1n04r2', type: 'mcq', promptAr: 'What was the Great Pyramid made of?', choices: ['Limestone blocks', 'Wood', 'Gold'], answer: 'Limestone blocks', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Customer', 'Is my car ready?'),
      DialogueLine('Mechanic', 'Not yet. It is being repaired now.'),
      DialogueLine('Customer', 'When will it be finished?'),
      DialogueLine('Mechanic', 'It will be ready by Friday.'),
    ], [
      Q(id: 'b1n04d1', type: 'mcq', promptAr: 'السيارة بتتصلح دلوقتي:', choices: ['It is being repaired.', 'It is repairing.', 'It repaired be.'], answer: 'It is being repaired.', why: 'is being + III.'),
    ]),
    writing: Writing('اكتب 3 جمل مبنية للمجهول عن مكان بتعرفه.', 'The bridge was built in 1998. It is used by thousands of people. It is cleaned every week.'),
    quiz: [
      Q(id: 'b1n04q1', type: 'mcq', promptAr: 'The telephone ___ by Bell.', choices: ['was invented', 'invented', 'is invent'], answer: 'was invented', why: 'was + III.'),
      Q(id: 'b1n04q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['all', 'spoken', 'English', 'world', 'is', 'over', 'the'], answer: 'English is spoken all over the world', why: 'passive.'),
      Q(id: 'b1n04q3', type: 'type', promptAr: 'اكتب بالإنجليزي: يصنع (التصريف الثالث)', answer: 'made', accept: ['made'], why: 'make-made-made.'),
      Q(id: 'b1n04q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'delivered', choices: ['delivered', 'discovered', 'repaired'], answer: 'delivered', why: 'delivered = اتوصّل.'),
      Q(id: 'b1n04q5', type: 'mcq', promptAr: 'These shoes ___ in Italy.', choices: ['are made', 'make', 'are making'], answer: 'are made', why: 'are + III.'),
      Q(id: 'b1n04q6', type: 'mcq', promptAr: 'The book was written ___ a famous author.', choices: ['by', 'from', 'with'], answer: 'by', why: 'by + الفاعل.'),
    ],
    speak: ['English is spoken all over the world.', 'The parcel was delivered yesterday.', 'The bridge was built in 1998.'],
  ),
];
