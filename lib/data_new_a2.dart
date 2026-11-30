import 'models.dart';

const unitsNewA2 = <Unit>[
  Unit(
    id: 'a2n01', level: 'A2', titleAr: 'قارن بين الحاجات', titleEn: 'Comparing things',
    vocab: [
      Vocab('bigger', 'أكبر', 'Cairo is bigger than Alexandria.'),
      Vocab('smaller', 'أصغر', 'My room is smaller than yours.'),
      Vocab('faster', 'أسرع', 'A train is faster than a bus.'),
      Vocab('more expensive', 'أغلى', 'Gold is more expensive than silver.'),
      Vocab('the best', 'الأفضل', 'This is the best pizza in town.'),
      Vocab('the worst', 'الأسوأ', 'That was the worst day.'),
      Vocab('cheaper', 'أرخص', 'Buses are cheaper than taxis.'),
      Vocab('as ... as', 'زي', 'He is as tall as his father.'),
    ],
    grammar: Grammar('Comparatives and superlatives', 'صفة قصيرة + er + than (taller than). صفة طويلة: more + صفة + than. الأعلى: the + est أو the most.', ['She is taller than me.', 'This phone is more expensive than that one.', 'It is the best film of the year.']),
    idioms: [
      Idiom('better late than never', 'أحسن متأخر من ماييجيش', 'Sorry I am late. Better late than never.'),
      Idiom('the more, the better', 'كل ما زاد كان أحسن', 'The more you practise, the better you speak.'),
    ],
    reading: Reading('Ahmed wants a new phone. Phone A costs 8,000 pounds. Phone B costs 6,000 pounds, so it is cheaper than phone A. But phone A has a better camera. The seller says phone A is the best phone in the shop. Ahmed thinks about it and buys phone B because he does not have much money.', [
      Q(id: 'a2n01r1', type: 'mcq', promptAr: 'Which phone is cheaper?', choices: ['Phone B', 'Phone A', 'They cost the same'], answer: 'Phone B', why: 'B بـ 6000 فهو أرخص.'),
      Q(id: 'a2n01r2', type: 'mcq', promptAr: 'Why does Ahmed buy phone B?', choices: ['He does not have much money', 'It has a better camera', 'The seller likes it'], answer: 'He does not have much money', why: 'النص بيقول كده.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Mona', 'Which is better, the blue bag or the black one?'),
      DialogueLine('Sara', 'The black one is bigger than the blue one.'),
      DialogueLine('Mona', 'But the blue one is cheaper.'),
      DialogueLine('Sara', 'True. I think it is the best choice.'),
    ], [
      Q(id: 'a2n01d1', type: 'mcq', promptAr: 'سارة بتقول إن الأسود أكبر:', choices: ['The black one is bigger than the blue one.', 'The black one is more big that the blue one.', 'The black one is biggest than the blue.'], answer: 'The black one is bigger than the blue one.', why: 'big -> bigger than.'),
    ]),
    writing: Writing('قارن بين مدينتين.', 'Cairo is bigger than Alexandria. Alexandria is quieter than Cairo. I think Alexandria is the best city.'),
    quiz: [
      Q(id: 'a2n01q1', type: 'mcq', promptAr: 'A bus is ___ than a taxi.', choices: ['cheaper', 'more cheap', 'cheapest'], answer: 'cheaper', why: 'cheap + er + than.'),
      Q(id: 'a2n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['film', 'the', 'This', 'is', 'best'], answer: 'This is the best film', why: 'the best.'),
      Q(id: 'a2n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: أسرع (fast)', answer: 'faster', accept: ['faster'], why: 'fast -> faster.'),
      Q(id: 'a2n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'expensive', choices: ['expensive', 'cheaper', 'smaller'], answer: 'expensive', why: 'expensive = غالي.'),
      Q(id: 'a2n01q5', type: 'mcq', promptAr: 'This book is ___ than that one. (interesting)', choices: ['more interesting', 'interestinger', 'most interesting'], answer: 'more interesting', why: 'صفة طويلة: more + صفة.'),
      Q(id: 'a2n01q6', type: 'mcq', promptAr: 'It is the ___ day of my life. (good)', choices: ['best', 'better', 'goodest'], answer: 'best', why: 'good -> best.'),
    ],
    speak: ['Cairo is bigger than Alexandria.', 'This is the best film.', 'Buses are cheaper than taxis.'],
  ),
  Unit(
    id: 'a2n02', level: 'A2', titleAr: 'خطط المستقبل', titleEn: 'Plans and predictions',
    vocab: [
      Vocab('plan', 'يخطط', 'I plan to travel next year.'),
      Vocab('next week', 'الأسبوع الجاي', 'We are meeting next week.'),
      Vocab('probably', 'غالبًا', 'It will probably rain.'),
      Vocab('maybe', 'يمكن', 'Maybe I will call him.'),
      Vocab('promise', 'يوعد', 'I promise I will help.'),
      Vocab('decide', 'يقرر', 'She decided to study abroad.'),
      Vocab('weather', 'الجو', 'The weather will be hot.'),
      Vocab('ticket', 'تذكرة', 'I have a train ticket.'),
    ],
    grammar: Grammar('will vs going to', 'going to للخطة اللي اتقررت (I am going to visit Aya). will للقرار اللحظي والتوقع والوعد (I will help you).', ['I am going to study tonight.', 'It will rain tomorrow.', 'I will help you with that.']),
    idioms: [
      Idiom('keep your fingers crossed', 'اتمنالي التوفيق', 'Keep your fingers crossed for me.'),
      Idiom('it is up to you', 'الأمر ليك', 'Where we eat? It is up to you.'),
    ],
    reading: Reading('Next month Karim is going to travel to Aswan. He has already bought the tickets. He thinks the weather will be very hot, so he will take a hat. His friend says, "I will drive you to the station." Karim says, "Thank you! I will call you when I arrive."', [
      Q(id: 'a2n02r1', type: 'mcq', promptAr: 'What has Karim already done?', choices: ['Bought the tickets', 'Taken a hat', 'Called his friend'], answer: 'Bought the tickets', why: 'النص: already bought the tickets.'),
      Q(id: 'a2n02r2', type: 'mcq', promptAr: 'Why will he take a hat?', choices: ['It will be hot', 'It will rain', 'It is a gift'], answer: 'It will be hot', why: 'النص: very hot.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Lara', 'What are you going to do this weekend?'),
      DialogueLine('Omar', 'I am going to visit my grandparents.'),
      DialogueLine('Lara', 'That sounds nice. Maybe I will join you.'),
      DialogueLine('Omar', 'Great, I will tell them.'),
    ], [
      Q(id: 'a2n02d1', type: 'mcq', promptAr: 'ازاي تقول خطة اتقررت؟', choices: ['I am going to visit my grandparents.', 'I will to visit my grandparents.', 'I go to visit grandparents.'], answer: 'I am going to visit my grandparents.', why: 'going to للخطة.'),
    ]),
    writing: Writing('اكتب 3 جمل عن خططك الأسبوع الجاي.', 'Next week I am going to visit my aunt. I am going to study English. I think it will be a good week.'),
    quiz: [
      Q(id: 'a2n02q1', type: 'mcq', promptAr: 'Look at the clouds! It ___ rain.', choices: ['is going to', 'will to', 'goes to'], answer: 'is going to', why: 'فيه دليل دلوقتي: going to.'),
      Q(id: 'a2n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['to', 'I', 'study', 'tonight', 'am', 'going'], answer: 'I am going to study tonight', why: 'going to.'),
      Q(id: 'a2n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: غالبًا', answer: 'probably', accept: ['probably'], why: 'غالبًا = probably.'),
      Q(id: 'a2n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'promise', choices: ['promise', 'plan', 'decide'], answer: 'promise', why: 'promise = يوعد.'),
      Q(id: 'a2n02q5', type: 'mcq', promptAr: 'The phone is ringing. I ___ answer it.', choices: ['will', 'am going', 'go to'], answer: 'will', why: 'قرار لحظي: will.'),
      Q(id: 'a2n02q6', type: 'mcq', promptAr: 'I ___ call you tomorrow. (وعد)', choices: ['will', 'am going to calling', 'goes to'], answer: 'will', why: 'وعد: will.'),
    ],
    speak: ['I am going to visit my aunt.', 'It will probably rain.', 'I will help you.'],
  ),
  Unit(
    id: 'a2n03', level: 'A2', titleAr: 'خبرات وأحداث', titleEn: 'Have you ever...?',
    vocab: [
      Vocab('ever', 'أي مرة', 'Have you ever been to Alexandria?'),
      Vocab('never', 'أبدًا', 'I have never seen snow.'),
      Vocab('already', 'بالفعل', 'I have already eaten.'),
      Vocab('yet', 'لسه', 'Have you finished yet?'),
      Vocab('just', 'لسه حالًا', 'I have just arrived.'),
      Vocab('visit', 'يزور', 'I have visited Luxor twice.'),
      Vocab('try', 'يجرب', 'Have you tried sushi?'),
      Vocab('abroad', 'برة البلد', 'He has lived abroad.'),
    ],
    grammar: Grammar('Present perfect', 'have/has + التصريف الثالث. للخبرات والحاجات اللي لسه آثارها موجودة، من غير ما نحدد وقتها.', ['I have visited Luxor.', 'She has never tried sushi.', 'Have you finished yet?']),
    idioms: [
      Idiom('once in a blue moon', 'نادرًا جدًا', 'He cooks once in a blue moon.'),
      Idiom('been there, done that', 'جربتها قبل كده', 'Skydiving? Been there, done that.'),
    ],
    reading: Reading('Yara has travelled a lot. She has visited Turkey, Spain and Italy. She has never been to Japan, but she wants to go. She has just booked a ticket for next spring. She has already learnt a few Japanese words.', [
      Q(id: 'a2n03r1', type: 'mcq', promptAr: 'Has Yara been to Japan?', choices: ['No, she has not', 'Yes, twice', 'Yes, last year'], answer: 'No, she has not', why: 'النص: never been to Japan.'),
      Q(id: 'a2n03r2', type: 'mcq', promptAr: 'What has she just done?', choices: ['Booked a ticket', 'Learnt Italian', 'Visited Spain'], answer: 'Booked a ticket', why: 'النص: just booked a ticket.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Adam', 'Have you ever tried Japanese food?'),
      DialogueLine('Yara', 'Yes, I have. I love sushi.'),
      DialogueLine('Adam', 'Have you been to Japan?'),
      DialogueLine('Yara', 'No, I have not. Not yet.'),
    ], [
      Q(id: 'a2n03d1', type: 'mcq', promptAr: 'الرد القصير الصح على Have you ever tried it؟', choices: ['Yes, I have.', 'Yes, I did have.', 'Yes, I tried have.'], answer: 'Yes, I have.', why: 'Yes, I have.'),
    ]),
    writing: Writing('اكتب 3 جمل عن حاجات عملتها في حياتك.', 'I have visited Cairo. I have never been to Paris. I have just finished my homework.'),
    quiz: [
      Q(id: 'a2n03q1', type: 'mcq', promptAr: 'She ___ never tried sushi.', choices: ['has', 'have', 'is'], answer: 'has', why: 'she + has.'),
      Q(id: 'a2n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['abroad', 'ever', 'been', 'Have', 'you'], answer: 'Have you ever been abroad', why: 'ترتيب سؤال present perfect.'),
      Q(id: 'a2n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: أبدًا (في المضارع التام)', answer: 'never', accept: ['never'], why: 'never = أبدًا.'),
      Q(id: 'a2n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'already', choices: ['already', 'yet', 'ever'], answer: 'already', why: 'already = بالفعل.'),
      Q(id: 'a2n03q5', type: 'mcq', promptAr: 'I have ___ finished. (لسه حالًا)', choices: ['just', 'ever', 'never'], answer: 'just', why: 'just = لسه حالًا.'),
      Q(id: 'a2n03q6', type: 'mcq', promptAr: 'Have you finished ___?', choices: ['yet', 'ever', 'just now'], answer: 'yet', why: 'yet في الأسئلة والنفي.'),
    ],
    speak: ['I have visited Luxor.', 'She has never tried sushi.', 'Have you finished yet?'],
  ),
];
