import 'models.dart';

const unitsB = <Unit>[
  Unit(
    id: 'B1', level: 'B1', titleAr: 'الشغل والمذاكرة', titleEn: 'Work and study',
    vocab: [
      Vocab('job', 'وظيفة', 'My job is interesting.'),
      Vocab('meeting', 'اجتماع', 'We have a meeting at ten.'),
      Vocab('office', 'مكتب', 'The office is near the metro.'),
      Vocab('busy', 'مشغول', 'I am very busy today.'),
      Vocab('break', 'استراحة', "Let's take a short break."),
      Vocab('learn', 'يتعلم', 'I am learning English.'),
      Vocab('practice', 'يتمرن', 'Practice English every day.'),
      Vocab('improve', 'يحسّن', 'I want to improve my English.'),
    ],
    grammar: Grammar(
      'المضارع المستمر مقابل البسيط',
      'المستمر (am/is/are + فعل + ing) لحاجة بتحصل دلوقتي أو مؤقتًا: I am working now. البسيط للعادات والحقائق: I work every day. كلمات بتساعدك تفرّق: now وat the moment للمستمر، وalways وevery day للبسيط.',
      ['I am working now.', 'I work every day.', 'She is studying at the moment.', 'He always drinks tea.'],
    ),
    idioms: [
      Idiom('get the hang of it', 'تبدأ تفهم طريقة الحاجة وتتعود عليها', "The new app is hard, but I'm getting the hang of it."),
      Idiom('back to the drawing board', 'نرجع نبدأ من الأول', 'The plan failed. Back to the drawing board.'),
    ],
    reading: Reading(
      'Nour is learning English these days. He practices every day after work. Right now, he is sitting in his room and studying new words. His job is busy, but he always finds thirty minutes to learn. He wants to improve his English for his work.',
      [
        Q(id: 'B1r1', type: 'mcq', promptAr: 'When does Nour practice?', choices: ['Every day after work', 'Only on Friday', 'Before work'], answer: 'Every day after work', why: 'مكتوب: He practices every day after work.'),
        Q(id: 'B1r2', type: 'mcq', promptAr: 'Why does he want to improve his English?', choices: ['For his work', 'For travel', 'For movies'], answer: 'For his work', why: 'مكتوب: for his work.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Ahmed', 'Hi Nour! What are you doing?'),
        DialogueLine('Nour', 'I am studying English. I have a test tomorrow.'),
        DialogueLine('Ahmed', 'You study every day! Are you free tonight?'),
        DialogueLine('Nour', 'Not tonight. I want to finish this unit.'),
        DialogueLine('Ahmed', 'Okay, no problem. Good luck!'),
      ],
      [
        Q(id: 'B1d1', type: 'mcq', promptAr: 'حد سألك "What are you doing?" دلوقتي. تجاوب:', choices: ['I am studying English.', 'I study English now.', 'I am study English.'], answer: 'I am studying English.', why: 'دلوقتي = مستمر: am + فعل + ing.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين: واحدة عن حاجة بتعملها كل يوم (بسيط)، وواحدة عن حاجة بتعملها دلوقتي (مستمر).',
      'I work every day. Right now, I am studying English.',
    ),
    quiz: [
      Q(id: 'B1q1', type: 'mcq', promptAr: 'Look! It ___ outside.', choices: ['is raining', 'rains', 'rain'], answer: 'is raining', why: 'Look! = بيحصل دلوقتي: مستمر.'),
      Q(id: 'B1q2', type: 'mcq', promptAr: 'She ___ English every day.', choices: ['studies', 'is studying', 'study'], answer: 'studies', why: 'every day = عادة: مضارع بسيط مع s.'),
      Q(id: 'B1q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['am', 'I', 'now', 'working'], answer: 'I am working now', why: 'الترتيب: I am working now.'),
      Q(id: 'B1q4', type: 'type', promptAr: 'اكمل: I want to ___ my English. (يحسّن)', answer: 'improve', why: 'improve = يحسّن / يطوّر.'),
      Q(id: 'B1q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'meeting', choices: ['meeting', 'eating', 'meaning'], answer: 'meeting', why: 'meeting = اجتماع.'),
      Q(id: 'B1q6', type: 'mcq', promptAr: '"I\'m getting the hang of it" معناها:', choices: ['بدأت أفهمها وأتعود عليها', 'بتعلق في الحبل', 'خسرت الحاجة'], answer: 'بدأت أفهمها وأتعود عليها', why: 'get the hang of it = تتعود وتفهم الطريقة.'),
    ],
    speak: ['I am learning English.', 'What are you doing?', 'I want to improve my English.'],
  ),
  Unit(
    id: 'B2', level: 'B1', titleAr: 'السفر', titleEn: 'Travel',
    vocab: [
      Vocab('airport', 'مطار', 'We arrived at the airport early.'),
      Vocab('ticket', 'تذكرة', 'I bought two tickets.'),
      Vocab('suitcase', 'شنطة سفر', 'My suitcase is heavy.'),
      Vocab('flight', 'رحلة طيران', 'The flight was three hours.'),
      Vocab('arrive', 'يوصل', 'We arrived in Cairo at nine.'),
      Vocab('leave', 'يغادر / يسيب', 'The plane leaves at seven.'),
      Vocab('hotel', 'فندق', 'The hotel was near the sea.'),
      Vocab('passport', 'جواز سفر', 'Do not forget your passport!'),
    ],
    grammar: Grammar(
      'الماضي البسيط: الأفعال الشاذة والسؤال بـ did',
      'أفعال كتير مش بتاخد ed وليها شكل تاني لازم نحفظه: go → went، eat → ate، see → saw، take → took، buy → bought، forget → forgot. في السؤال والنفي بنستخدم did، والفعل بيرجع للمصدر: Did you go؟ مش Did you went.',
      ['I went to Cairo last month.', 'Did you take a taxi?', 'We ate at the airport.', 'She did not forget her passport.'],
    ),
    idioms: [
      Idiom('hit the road', 'نتحرك / نمشي نبدأ الرحلة', "It's late. Let's hit the road!"),
      Idiom('in the same boat', 'في نفس الموقف / نفس المشكلة', "We are all late. We're in the same boat."),
    ],
    reading: Reading(
      'Last month, I went to Cairo with my brother. We took a taxi to the airport at six in the morning. Our flight left at eight. The flight was short, only one hour. We arrived at nine and went to the hotel. It was a great trip.',
      [
        Q(id: 'B2r1', type: 'mcq', promptAr: 'How did they go to the airport?', choices: ['By taxi', 'By bus', 'By metro'], answer: 'By taxi', why: 'مكتوب: We took a taxi to the airport.'),
        Q(id: 'B2r2', type: 'mcq', promptAr: 'When did the flight leave?', choices: ['At eight', 'At six', 'At nine'], answer: 'At eight', why: 'مكتوب: Our flight left at eight.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Officer', 'Good morning. Can I see your passport, please?'),
        DialogueLine('Nour', 'Sure, here you are.'),
        DialogueLine('Officer', 'Where are you flying today?'),
        DialogueLine('Nour', 'To Cairo. My flight leaves at eight.'),
        DialogueLine('Officer', 'Thank you. Have a nice flight!'),
        DialogueLine('Nour', 'Thank you!'),
      ],
      [
        Q(id: 'B2d1', type: 'mcq', promptAr: 'الموظف قال "Can I see your passport?" ردك الأدب:', choices: ['Sure, here you are.', 'No way!', 'Why you want?'], answer: 'Sure, here you are.', why: 'here you are = اتفضل، رد مهذب وطبيعي.'),
      ],
    ),
    writing: Writing(
      'اكتب 3 جمل عن رحلة عملتها قبل كده: رحت فين، وإزاي، وعملت إيه.\nUse: went / took / ate',
      'Last year I went to Luxor. We took the train. We visited the temples and ate koshari.',
    ),
    quiz: [
      Q(id: 'B2q1', type: 'mcq', promptAr: 'I ___ to Cairo yesterday.', choices: ['went', 'go', 'goed'], answer: 'went', why: 'go في الماضي = went، مش goed.'),
      Q(id: 'B2q2', type: 'mcq', promptAr: '___ you enjoy the flight?', choices: ['Did', 'Do', 'Does'], answer: 'Did', why: 'سؤال في الماضي = Did + المصدر.'),
      Q(id: 'B2q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['took', 'We', 'a', 'to', 'taxi', 'airport', 'the'], answer: 'We took a taxi to the airport', why: 'الترتيب: We took a taxi to the airport.'),
      Q(id: 'B2q4', type: 'type', promptAr: 'اكمل بالماضي: I ___ my passport at home. (forget)', answer: 'forgot', why: 'forget في الماضي = forgot.'),
      Q(id: 'B2q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'flight', choices: ['flight', 'light', 'fight'], answer: 'flight', why: 'flight = رحلة طيران.'),
      Q(id: 'B2q6', type: 'mcq', promptAr: '"Let\'s hit the road" معناها:', choices: ['يلا نتحرك', 'اضرب الطريق', 'الطريق اتضرب'], answer: 'يلا نتحرك', why: 'hit the road = نبدأ الرحلة / نمشي.'),
    ],
    speak: ['Can I see your passport, please?', 'My flight leaves at eight.', 'We took a taxi to the airport.'],
  ),
  Unit(
    id: 'B3', level: 'B1', titleAr: 'المشاعر والمقارنات', titleEn: 'Feelings and comparisons',
    vocab: [
      Vocab('happy', 'مبسوط', 'I am happy today.'),
      Vocab('tired', 'تعبان', 'I feel tired after work.'),
      Vocab('angry', 'زعلان / غاضب', 'He was angry about the news.'),
      Vocab('worried', 'قلقان', 'She is worried about the exam.'),
      Vocab('excited', 'متحمس', 'I am excited about the trip.'),
      Vocab('bored', 'زهقان', 'The movie was boring. I felt bored.'),
      Vocab('proud', 'فخور', 'My father is proud of me.'),
      Vocab('nervous', 'متوتر', 'I get nervous before interviews.'),
    ],
    grammar: Grammar(
      'المقارنة والتفضيل: Comparative & Superlative',
      'للمقارنة بين اتنين: الصفة القصيرة + er + than: taller than. والصفة الطويلة: more + الصفة: more beautiful. للتفضيل الأعلى: the + الصفة + est أو the most: the tallest، the most beautiful. وفي كلمات شاذة: good → better → the best، bad → worse → the worst.',
      ['My English is better than last year.', 'Cairo is bigger than my town.', 'This is the best movie.', 'She is taller than me.'],
    ),
    idioms: [
      Idiom('on cloud nine', 'في قمة السعادة', 'She passed the exam. She is on cloud nine!'),
      Idiom('down to earth', 'متواضع وواقعي', 'He is famous but very down to earth.'),
    ],
    reading: Reading(
      'My sister Salma is the happiest person in our family. She is always excited about new things. Last week she was nervous before her exam, but now she is proud, because she passed. I am taller than Salma, but she is smarter than me!',
      [
        Q(id: 'B3r1', type: 'mcq', promptAr: 'How did Salma feel before the exam?', choices: ['Nervous', 'Bored', 'Angry'], answer: 'Nervous', why: 'مكتوب: she was nervous before her exam.'),
        Q(id: 'B3r2', type: 'mcq', promptAr: 'Who is taller?', choices: ['The writer', 'Salma', 'The father'], answer: 'The writer', why: 'مكتوب: I am taller than Salma.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Sara', 'You look very happy today, Nour!'),
        DialogueLine('Nour', 'I am! My English is better than last month.'),
        DialogueLine('Sara', "That's great! Are you nervous about the test?"),
        DialogueLine('Nour', 'A little, but I am more excited than nervous.'),
        DialogueLine('Sara', 'I am proud of you. You work hard.'),
      ],
      [
        Q(id: 'B3d1', type: 'mcq', promptAr: 'عايز تقول إنجليزيتك أحسن من الشهر اللي فات. تقول:', choices: ['My English is better than last month.', 'My English is more good than last month.', 'My English better last month.'], answer: 'My English is better than last month.', why: 'good شاذة: better، مش more good.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين فيهم مقارنة.\nUse: than / the + est / the most',
      'My phone is better than my old phone. This is the most interesting book I know.',
    ),
    quiz: [
      Q(id: 'B3q1', type: 'mcq', promptAr: 'Cairo is ___ than my town.', choices: ['bigger', 'big', 'more big'], answer: 'bigger', why: 'صفة قصيرة: big + er، وبنضاعف الـ g.'),
      Q(id: 'B3q2', type: 'mcq', promptAr: 'This is ___ movie I know.', choices: ['the best', 'better', 'good'], answer: 'the best', why: 'تفضيل: the best، وgood شاذة.'),
      Q(id: 'B3q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['is', 'She', 'taller', 'me', 'than'], answer: 'She is taller than me', why: 'الترتيب: She is taller than me.'),
      Q(id: 'B3q4', type: 'type', promptAr: 'اكمل: I feel ___ today. (تعبان)', answer: 'tired', why: 'tired = تعبان.'),
      Q(id: 'B3q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'worried', choices: ['worried', 'hurried', 'married'], answer: 'worried', why: 'worried = قلقان.'),
      Q(id: 'B3q6', type: 'mcq', promptAr: '"She is on cloud nine" معناها:', choices: ['في قمة السعادة', 'طايرة في السحاب', 'مشتتة'], answer: 'في قمة السعادة', why: 'on cloud nine = مبسوطة جدًا جدًا.'),
    ],
    speak: ['I feel tired today.', 'My English is better than last month.', 'This is the best movie.'],
  ),
  Unit(
    id: 'B4', level: 'B1', titleAr: 'الخطط والمستقبل', titleEn: 'Plans and the future',
    vocab: [
      Vocab('plan', 'خطة / يخطط', 'We plan to travel next month.'),
      Vocab('tomorrow', 'بكرة', 'I am going to study tomorrow.'),
      Vocab('weekend', 'أجازة نهاية الأسبوع', 'What are your plans for the weekend?'),
      Vocab('decide', 'يقرر', 'We decided to stay home.'),
      Vocab('hope', 'يأمل / يتمنى', 'I hope to visit London one day.'),
      Vocab('maybe', 'يمكن / ممكن', "Maybe I'll go out tonight."),
      Vocab('soon', 'قريب', 'See you soon!'),
      Vocab('promise', 'وعد / يوعد', 'I promise to call you.'),
    ],
    grammar: Grammar(
      'المستقبل: going to مقابل will',
      'going to لخطة أو قرار مأخود قبل الكلام: I am going to study tonight (أنا ناوي). will لقرار لحظي أو وعد أو توقع: It is hot. I will open the window. I will help you, I promise. الاتنين صح كتير، بس دي القاعدة الأساسية.',
      ['I am going to study tonight.', 'I will help you, I promise.', 'It is going to rain. Look at the clouds.', 'I think Egypt will win.'],
    ),
    idioms: [
      Idiom('the ball is in your court', 'القرار قرارك دلوقتي', "I gave you my offer. Now the ball is in your court."),
      Idiom('call it a day', 'ننهي الشغل للنهاردة', "We worked ten hours. Let's call it a day."),
    ],
    reading: Reading(
      'Next weekend is going to be busy. On Friday, I am going to visit my family. My mother is going to cook my favorite food. On Saturday, maybe I will meet my friends. I hope the weather will be nice. I promise I will rest on Sunday!',
      [
        Q(id: 'B4r1', type: 'mcq', promptAr: 'What is he going to do on Friday?', choices: ['Visit his family', 'Meet his friends', 'Rest'], answer: 'Visit his family', why: 'مكتوب: On Friday, I am going to visit my family.'),
        Q(id: 'B4r2', type: 'mcq', promptAr: 'What does he promise?', choices: ['To rest on Sunday', 'To cook', 'To work on Saturday'], answer: 'To rest on Sunday', why: 'مكتوب: I promise I will rest on Sunday.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Omar', 'What are you going to do this weekend?'),
        DialogueLine('Nour', 'I am going to visit my family on Friday. And you?'),
        DialogueLine('Omar', "I don't know yet. Maybe I'll stay home."),
        DialogueLine('Nour', "Why don't you come with me?"),
        DialogueLine('Omar', "Good idea! I'll ask my father."),
      ],
      [
        Q(id: 'B4d1', type: 'mcq', promptAr: 'عايز تسأل عن خطط صاحبك للويك إند. تقول:', choices: ['What are you going to do this weekend?', 'What you will doing weekend?', 'What do you will do this weekend?'], answer: 'What are you going to do this weekend?', why: 'للخطط: What are you going to do...؟'),
      ],
    ),
    writing: Writing(
      'اكتب 3 جمل عن خططك الأسبوع الجاي.\nUse: going to / will',
      'I am going to visit my family. I am going to study English. I think I will rest on Sunday.',
    ),
    quiz: [
      Q(id: 'B4q1', type: 'mcq', promptAr: 'I promise I ___ you.', choices: ['will help', 'am help', 'helping'], answer: 'will help', why: 'الوعد = will.'),
      Q(id: 'B4q2', type: 'mcq', promptAr: 'We ___ travel next month. (خطة مأخودة)', choices: ['are going to', 'will to', 'going'], answer: 'are going to', why: 'خطة موجودة = going to.'),
      Q(id: 'B4q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['going', 'I', 'am', 'to', 'tonight', 'study'], answer: 'I am going to study tonight', why: 'الترتيب: I am going to study tonight.'),
      Q(id: 'B4q4', type: 'type', promptAr: 'اكمل: See you ___! (قريب)', answer: 'soon', why: 'soon = قريب.'),
      Q(id: 'B4q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'soon', choices: ['soon', 'zoom', 'noon'], answer: 'soon', why: 'soon = قريب.'),
      Q(id: 'B4q6', type: 'mcq', promptAr: '"Let\'s call it a day" معناها:', choices: ['ننهي الشغل للنهاردة', 'نتصل بالنهار', 'نسمي اليوم'], answer: 'ننهي الشغل للنهاردة', why: 'call it a day = نوقف هنا ونكمل بكرة.'),
    ],
    speak: ['What are you going to do this weekend?', 'I am going to visit my family.', 'I will help you, I promise.'],
  ),
];
