import 'models.dart';

const unitsC = <Unit>[
  Unit(
    id: 'C1', level: 'B2', titleAr: 'الأخبار والتجارب', titleEn: 'News and experiences',
    vocab: [
      Vocab('news', 'أخبار', 'I have good news for you.'),
      Vocab('happen', 'يحصل', 'What happened yesterday?'),
      Vocab('recently', 'مؤخرًا', 'I have recently started a new job.'),
      Vocab('already', 'بالفعل / خلاص', 'I have already eaten.'),
      Vocab('yet', 'لسه / حتى الآن', "I haven't finished yet."),
      Vocab('ever', 'من قبل', 'Have you ever been to Luxor?'),
      Vocab('never', 'أبدًا', 'I have never seen snow.'),
      Vocab('just', 'للتو / دلوقتي حالًا', 'She has just arrived.'),
    ],
    grammar: Grammar(
      'المضارع التام مقابل الماضي البسيط',
      'المضارع التام (have/has + التصريف التالت) لتجربة من غير وقت محدد، أو حدث لسه أثره موجود: I have visited Luxor twice. الماضي البسيط لحدث في وقت محدد خلص: I visited Luxor in 2019. just وalready وyet وever وnever بيجوا مع التام غالبًا.',
      ['I have visited Luxor twice.', 'I visited Luxor in 2019.', 'She has just finished her work.', "I haven't eaten yet."],
    ),
    idioms: [
      Idiom('break the ice', 'يكسر حاجز الخجل في أول تعارف', 'He told a joke to break the ice.'),
      Idiom('once in a blue moon', 'نادرًا جدًا', 'We eat out once in a blue moon.'),
    ],
    reading: Reading(
      'I have recently started a new job in a big company. I have already met most of my colleagues, and they have been very friendly. I have never worked in such a big place before. So far, everything has gone well, and I have just finished my first month.',
      [
        Q(id: 'C1r1', type: 'mcq', promptAr: 'Has he worked in a big place before?', choices: ["No, never", 'Yes, twice', 'Yes, recently'], answer: 'No, never', why: 'مكتوب: I have never worked in such a big place before.'),
        Q(id: 'C1r2', type: 'mcq', promptAr: 'What has he just finished?', choices: ['His first month', 'His studies', 'A big project'], answer: 'His first month', why: 'مكتوب: I have just finished my first month.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Hassan', "Nour! I haven't seen you for ages!"),
        DialogueLine('Nour', 'I know! I have recently started a new job.'),
        DialogueLine('Hassan', 'Really? How has it been so far?'),
        DialogueLine('Nour', "It has been great. I've already learned a lot."),
        DialogueLine('Hassan', "That's wonderful. Let's meet soon and catch up."),
      ],
      [
        Q(id: 'C1d1', type: 'mcq', promptAr: 'عايز تقول إنك بدأت شغل جديد مؤخرًا. تقول:', choices: ['I have recently started a new job.', 'I recently have start a new job.', 'I am recently started a new job.'], answer: 'I have recently started a new job.', why: 'recently بتيجي غالبًا مع المضارع التام.'),
      ],
    ),
    writing: Writing(
      'اكتب 3 جمل: تجربة عملتها قبل كده، وحاجة معملتهاش أبد، وحاجة لسه مخلصتهاش.\nUse: ever / never / yet',
      "I have visited Luxor twice. I have never seen snow. I haven't finished my book yet.",
    ),
    quiz: [
      Q(id: 'C1q1', type: 'mcq', promptAr: 'I ___ him yesterday.', choices: ['saw', 'have seen', 'see'], answer: 'saw', why: 'yesterday وقت محدد خلص = ماضي بسيط.'),
      Q(id: 'C1q2', type: 'mcq', promptAr: 'She ___ just ___ home.', choices: ['has / arrived', 'arrives / now', 'is / arrive'], answer: 'has / arrived', why: 'just + مضارع تام: has arrived.'),
      Q(id: 'C1q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['have', 'I', 'never', 'been', 'to', 'London'], answer: 'I have never been to London', why: 'الترتيب: I have never been to London.'),
      Q(id: 'C1q4', type: 'type', promptAr: 'اكمل: Have you ___ been to Luxor? (من قبل)', answer: 'ever', why: 'ever بتيجي في السؤال مع المضارع التام.'),
      Q(id: 'C1q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'recently', choices: ['recently', 'decently', 'presently'], answer: 'recently', why: 'recently = مؤخرًا.'),
      Q(id: 'C1q6', type: 'mcq', promptAr: '"once in a blue moon" معناها:', choices: ['نادرًا جدًا', 'كل ليلة', 'في القمر الأزرق'], answer: 'نادرًا جدًا', why: 'blue moon = حدث نادر.'),
    ],
    speak: ['I have never seen snow.', 'Have you ever been to Luxor?', 'She has just arrived.'],
  ),
  Unit(
    id: 'C2', level: 'B2', titleAr: 'مشاكل وحلول ونصايح', titleEn: 'Problems and advice',
    vocab: [
      Vocab('problem', 'مشكلة', 'We have a small problem.'),
      Vocab('solve', 'يحل', 'We solved the problem together.'),
      Vocab('advise', 'ينصح', 'I advise you to see a doctor.'),
      Vocab('advice', 'نصيحة (اسم)', 'Can I give you some advice?'),
      Vocab('choice', 'اختيار', 'You have two choices.'),
      Vocab('fix', 'يصلّح', 'He fixed my phone in an hour.'),
      Vocab('avoid', 'يتجنب', 'Avoid heavy food at night.'),
      Vocab('if', 'لو / إذا', 'If it rains, we stay home.'),
    ],
    grammar: Grammar(
      'الجمل الشرطية: If الأولى والتانية',
      'الأولى (ممكنة الحدوث): if + مضارع بسيط، وwill في الجواب: If it rains, we will stay home. التانية (تخيلية أو مستبعدة): if + ماضي بسيط، وwould في الجواب: If I had money, I would travel. لاحظ: I were أصح من I was في الشرطية الرسمية.',
      ['If it rains, we will stay home.', 'If you study, you will pass.', 'If I had money, I would travel.', 'If I were you, I would apologize.'],
    ),
    idioms: [
      Idiom('a blessing in disguise', 'نعمة في صورة نقمة — حاجة باينة وحشة وطلعت خير', 'Losing that job was a blessing in disguise.'),
      Idiom('beat around the bush', 'يتكلم بلف ودوران من غير ما يدخل في الموضوع', 'Stop beating around the bush and tell me!'),
    ],
    reading: Reading(
      'My friend Karim had a problem: his English was weak and he had an important interview. I gave him some advice. I told him: if you practise thirty minutes a day, you will improve quickly. If I were you, I would also watch short videos in English. He followed the advice, solved the problem, and passed the interview.',
      [
        Q(id: 'C2r1', type: 'mcq', promptAr: "What was Karim's problem?", choices: ['His English was weak', 'He lost his phone', 'He was sick'], answer: 'His English was weak', why: 'مكتوب: his English was weak.'),
        Q(id: 'C2r2', type: 'mcq', promptAr: 'What happened at the end?', choices: ['He passed the interview', 'He failed the interview', 'He cancelled the interview'], answer: 'He passed the interview', why: 'مكتوب: and passed the interview.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Dina', 'Nour, can I ask you for some advice?'),
        DialogueLine('Nour', 'Of course! What happened?'),
        DialogueLine('Dina', 'My English speaking is weak. What should I do?'),
        DialogueLine('Nour', 'If I were you, I would practise speaking every day, even alone.'),
        DialogueLine('Dina', 'Good idea. And if I make mistakes?'),
        DialogueLine('Nour', "Mistakes are fine! If you don't try, you won't learn."),
      ],
      [
        Q(id: 'C2d1', type: 'mcq', promptAr: 'عايز تنصح صاحبك بطريقة مهذبة. تقول:', choices: ['If I were you, I would practise every day.', 'You must practise or you fail.', 'Practise, it is your problem.'], answer: 'If I were you, I would practise every day.', why: 'If I were you, I would... أشهر صيغة نصيحة مهذبة.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين نصيحة لحد إنجليزيته ضعيفة: واحدة بالشرطية الأولى وواحدة بالتانية.',
      'If you practise every day, you will improve. If I were you, I would speak English with friends.',
    ),
    quiz: [
      Q(id: 'C2q1', type: 'mcq', promptAr: 'If it rains, we ___ at home.', choices: ['will stay', 'would stay', 'stayed'], answer: 'will stay', why: 'شرطية أولى: if + مضارع، والجواب will.'),
      Q(id: 'C2q2', type: 'mcq', promptAr: 'If I ___ rich, I would buy a house.', choices: ['were', 'am', 'will be'], answer: 'were', why: 'شرطية تانية: if + ماضي (were)، والجواب would.'),
      Q(id: 'C2q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['you', 'If', 'study', 'will', 'you', 'pass'], answer: 'If you study you will pass', why: 'الترتيب: If you study, you will pass.'),
      Q(id: 'C2q4', type: 'type', promptAr: 'اكمل: I advise you ___ a doctor. (see)', answer: 'to see', why: 'advise + مفعول + to + مصدر.'),
      Q(id: 'C2q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'advice', choices: ['advice', 'advise', 'ice'], answer: 'advice', why: 'advice الاسم (نصيحة)، وadvise الفعل (ينصح).'),
      Q(id: 'C2q6', type: 'mcq', promptAr: '"a blessing in disguise" معناها:', choices: ['نعمة في صورة نقمة', 'حاجة متنكرة', 'دعوة مستجابة'], answer: 'نعمة في صورة نقمة', why: 'حاجة شكلها وحش بس طلعت خير.'),
    ],
    speak: ['If it rains, we will stay home.', 'If I were you, I would practise every day.', 'Can I give you some advice?'],
  ),
  Unit(
    id: 'C3', level: 'B2', titleAr: 'الإنجليزي الرسمي', titleEn: 'Formal English',
    vocab: [
      Vocab('request', 'طلب (رسمي)', 'We received your request.'),
      Vocab('require', 'يتطلب', 'This job requires experience.'),
      Vocab('inform', 'يُعلِم (رسمي)', 'We would like to inform you that...'),
      Vocab('assist', 'يساعد (رسمي)', 'How can I assist you?'),
      Vocab('purchase', 'يشتري (رسمي)', 'Tickets can be purchased online.'),
      Vocab('apologize', 'يعتذر', 'We apologize for the delay.'),
      Vocab('confirm', 'يأكد', 'Please confirm your attendance.'),
      Vocab('attend', 'يحضر', 'I will attend the meeting.'),
    ],
    grammar: Grammar(
      'المبني للمجهول: Passive Voice',
      'لما المهم الحدث مش مين عمله: الفاعل الحقيقي بيبقى مفعول. التكوين: is/are/was/were/been + التصريف التالت. الفعل العادي بيبقى: Someone wrote the report. والمبني للمجهول: The report was written. بنستخدمه كتير في الإيميلات الرسمية.',
      ['The report was written yesterday.', 'English is spoken here.', 'The tickets were sold online.', 'Your request has been received.'],
    ),
    idioms: [
      Idiom('cut corners', 'يختصر على حساب الجودة', 'They cut corners and the product broke.'),
      Idiom('the last straw', 'القشة اللي قصمت ظهر البعير', 'Being late again was the last straw.'),
    ],
    reading: Reading(
      'Dear Mr. Nour, We would like to inform you that your request has been received. Your tickets will be sent by email within two days. Payment can be made online. If any help is required, our team will assist you. We apologize for any delay. Best regards, The Support Team.',
      [
        Q(id: 'C3r1', type: 'mcq', promptAr: 'How will the tickets be sent?', choices: ['By email', 'By post', 'By hand'], answer: 'By email', why: 'مكتوب: Your tickets will be sent by email.'),
        Q(id: 'C3r2', type: 'mcq', promptAr: 'What does the team apologize for?', choices: ['Any delay', 'The price', 'The tickets'], answer: 'Any delay', why: 'مكتوب: We apologize for any delay.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Receptionist', 'Good morning. How can I assist you?'),
        DialogueLine('Nour', 'I would like to confirm my reservation, please.'),
        DialogueLine('Receptionist', 'Certainly. May I have your name?'),
        DialogueLine('Nour', 'Nour Maher.'),
        DialogueLine('Receptionist', 'Your reservation is confirmed. Is there anything else?'),
        DialogueLine('Nour', 'No, thank you. That is all.'),
      ],
      [
        Q(id: 'C3d1', type: 'mcq', promptAr: 'في موقف رسمي عايز تطلب تأكيد حجزك. الأنسب:', choices: ['I would like to confirm my reservation, please.', 'Confirm my booking now.', 'Give me my reservation.'], answer: 'I would like to confirm my reservation, please.', why: 'I would like to... + please = طلب رسمي مهذب.'),
      ],
    ),
    writing: Writing(
      'اكتب سطرين رسميين لإيميل: سطر افتتاحية (نعلم حضرتك بـ...) وسطر ختامي (نعتذر عن...).',
      'We would like to inform you that your request has been received. We apologize for any delay.',
    ),
    quiz: [
      Q(id: 'C3q1', type: 'mcq', promptAr: 'The letter ___ yesterday.', choices: ['was sent', 'sent', 'is send'], answer: 'was sent', why: 'مبني للمجهول في الماضي: was + التصريف التالت.'),
      Q(id: 'C3q2', type: 'mcq', promptAr: 'English ___ in many countries.', choices: ['is spoken', 'speaks', 'spoke'], answer: 'is spoken', why: 'مبني للمجهول في المضارع: is + spoken.'),
      Q(id: 'C3q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['was', 'The', 'cake', 'made', 'by', 'mom'], answer: 'The cake was made by mom', why: 'الترتيب: The cake was made by mom.'),
      Q(id: 'C3q4', type: 'type', promptAr: 'اكمل: The tickets ___ sold online. (be في الماضي)', answer: 'were', accept: ['were sold'], why: 'were + sold = اتباعوا.'),
      Q(id: 'C3q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'confirm', choices: ['confirm', 'conform', 'confront'], answer: 'confirm', why: 'confirm = يأكد.'),
      Q(id: 'C3q6', type: 'mcq', promptAr: '"cut corners" معناها:', choices: ['يختصر على حساب الجودة', 'يقص الزوايا', 'ياخد طريق مختصر'], answer: 'يختصر على حساب الجودة', why: 'cut corners = توفير غشيم بيخرب النتيجة.'),
    ],
    speak: ['How can I assist you?', 'I would like to confirm my reservation, please.', 'We apologize for the delay.'],
  ),
  Unit(
    id: 'C4', level: 'B2', titleAr: 'نقل الكلام', titleEn: 'Reported speech',
    vocab: [
      Vocab('said', 'قال', 'He said he was tired.'),
      Vocab('told', 'قال لـ / أخبر', 'She told me to wait.'),
      Vocab('ask', 'يسأل', 'He asked where I lived.'),
      Vocab('explain', 'يشرح', 'The teacher explained the rule.'),
      Vocab('mention', 'يذكر', 'He mentioned your name.'),
      Vocab('according to', 'وفقًا لـ / على حسب كلام', 'According to Omar, the meeting is at nine.'),
      Vocab('however', 'لكن / مع ذلك (رسمي)', 'It was hard. However, we finished.'),
      Vocab('although', 'بالرغم من', 'Although it rained, we went out.'),
    ],
    grammar: Grammar(
      'الكلام المنقول: Reported Speech',
      'لما نحكي حد قال إيه، الزمن بيرجع خطوة ورا: am/is → was، will → would، can → could، ماضي → ماضي تام. He said he was tired. (= هو قال: I am tired). say من غير مفعول: He said that... وتell لازم مفعول: She told me to wait. وللسؤال المنقول: He asked where I lived (من غير did ومن غير علامة استفهام).',
      ['He said he was tired.', 'She told me to wait.', 'He asked where I lived.', 'They said they would come.'],
    ),
    idioms: [
      Idiom('by the book', 'بالقانون والنظام تمامًا', 'The manager does everything by the book.'),
      Idiom('burn the midnight oil', 'يسهر يشتغل أو يذاكر', 'I burned the midnight oil to finish the project.'),
    ],
    reading: Reading(
      'Yesterday Omar told me that the meeting had been moved to nine. He said the manager wanted everyone to attend. According to Omar, the manager explained that the project was late. He asked where I had been all week. Although the news was not great, I was happy to know everything before Monday.',
      [
        Q(id: 'C4r1', type: 'mcq', promptAr: 'What did Omar say about the meeting?', choices: ['It was moved to nine', 'It was cancelled', 'It was on Monday'], answer: 'It was moved to nine', why: 'مكتوب: the meeting had been moved to nine.'),
        Q(id: 'C4r2', type: 'mcq', promptAr: 'What did the manager explain?', choices: ['The project was late', 'The project was cancelled', 'The project was easy'], answer: 'The project was late', why: 'مكتوب: the manager explained that the project was late.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Mona', 'What did the doctor say, Nour?'),
        DialogueLine('Nour', 'He said I was fine, but I should rest more.'),
        DialogueLine('Mona', 'Did he give you any medicine?'),
        DialogueLine('Nour', 'No. He told me to drink more water and sleep early.'),
        DialogueLine('Mona', 'Good. He also told me to remind you!'),
      ],
      [
        Q(id: 'C4d1', type: 'mcq', promptAr: 'الدكتور قال "You are fine". تنقل كلامه تقول:', choices: ['He said I was fine.', 'He said I am fine now today.', 'He told I was fine.'], answer: 'He said I was fine.', why: 'is → was في النقل، وsaid من غير مفعول صح هنا.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين تنقل فيهم كلام حد.\nUse: said / told me',
      'My friend said he was busy. My mother told me to call her.',
    ),
    quiz: [
      Q(id: 'C4q1', type: 'mcq', promptAr: 'He said he ___ tired.', choices: ['was', 'is', 'be'], answer: 'was', why: 'في النقل: is → was.'),
      Q(id: 'C4q2', type: 'mcq', promptAr: 'She told me ___ wait.', choices: ['to', 'for', 'that'], answer: 'to', why: 'tell + مفعول + to + مصدر.'),
      Q(id: 'C4q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['said', 'He', 'was', 'he', 'busy'], answer: 'He said he was busy', why: 'الترتيب: He said he was busy.'),
      Q(id: 'C4q4', type: 'type', promptAr: 'اكمل: He asked where I ___. (live في النقل)', answer: 'lived', why: 'في السؤال المنقول الزمن بيرجع: live → lived.'),
      Q(id: 'C4q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'although', choices: ['although', 'also', 'always'], answer: 'although', why: 'although = بالرغم من.'),
      Q(id: 'C4q6', type: 'mcq', promptAr: '"burn the midnight oil" معناها:', choices: ['يسهر يشتغل أو يذاكر', 'يحرق الزيت', 'يدفع فلوس كتير'], answer: 'يسهر يشتغل أو يذاكر', why: 'زمان كانوا بيشتغلوا على ضوء الزيت بالليل.'),
    ],
    speak: ['He said he was tired.', 'She told me to wait.', 'According to Omar, the meeting is at nine.'],
  ),
];
