import 'models.dart';

const unitsA = <Unit>[
  Unit(
    id: 'A1', level: 'A1', titleAr: 'التحيات والتعريف بنفسك', titleEn: 'Greetings and introductions',
    vocab: [
      Vocab('hello', 'مرحبًا', 'Hello, my name is Nour.'),
      Vocab('name', 'اسم', 'What is your name?'),
      Vocab('morning', 'صباح', 'Good morning, teacher.'),
      Vocab('friend', 'صديق', 'This is my friend Omar.'),
      Vocab('nice', 'لطيف', 'Nice to meet you.'),
      Vocab('from', 'من (للبلد)', 'I am from Egypt.'),
      Vocab('live', 'يعيش / يسكن', 'I live in Alexandria.'),
      Vocab('speak', 'يتكلم', 'I speak Arabic and English.'),
    ],
    grammar: Grammar(
      'فعل الكينونة: am / is / are',
      'am بتيجي مع I بس. is مع المفرد زي he وshe وit. وare مع you وwe وthey. في السؤال بنقدّم الفعل: Are you from Egypt؟',
      ['I am Nour.', 'She is a teacher.', 'They are my friends.', 'Are you from Egypt?'],
    ),
    idioms: [
      Idiom("How's it going?", 'إزيك؟ / عامل إيه — سؤال عن الحال', "How's it going? Pretty good!"),
      Idiom('Take care', 'خلي بالك من نفسك — بتتقال عند الوداع', 'See you later, take care!'),
    ],
    reading: Reading(
      'Hello! My name is Sara. I am from Egypt. I live in Cairo. I am a teacher. I speak Arabic and English. This is my friend Omar. He is a doctor.',
      [
        Q(id: 'A1r1', type: 'mcq', promptAr: 'Where is Sara from?', choices: ['Egypt', 'England', 'France'], answer: 'Egypt', why: 'مكتوب: I am from Egypt.'),
        Q(id: 'A1r2', type: 'mcq', promptAr: 'What is Omar?', choices: ['A doctor', 'A teacher', 'A student'], answer: 'A doctor', why: 'مكتوب: He is a doctor.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Sara', "Hi! My name is Sara. What's your name?"),
        DialogueLine('Nour', "I'm Nour. Nice to meet you, Sara."),
        DialogueLine('Sara', 'Nice to meet you too. Where are you from?'),
        DialogueLine('Nour', "I'm from Egypt. I live in Alexandria."),
        DialogueLine('Sara', "Oh, nice! I speak Arabic and a little English."),
      ],
      [
        Q(id: 'A1d1', type: 'mcq', promptAr: 'سارة قالت لك "Nice to meet you". ترد تقول إيه؟', choices: ['Nice to meet you too.', 'Good night.', 'I am 26 years old.'], answer: 'Nice to meet you too.', why: 'الرد الطبيعي إنك ترجع نفس التحية.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين تعرّف بنفسك: اسمك وبلدك.\nUse: I am / I live',
      "My name is Nour. I am from Egypt. I live in Alexandria.",
    ),
    quiz: [
      Q(id: 'A1q1', type: 'mcq', promptAr: 'I ___ from Egypt.', choices: ['am', 'is', 'are'], answer: 'am', why: 'am بتيجي مع I.'),
      Q(id: 'A1q2', type: 'mcq', promptAr: 'They ___ my friends.', choices: ['are', 'is', 'am'], answer: 'are', why: 'are مع they.'),
      Q(id: 'A1q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['is', 'name', 'Nour', 'My'], answer: 'My name is Nour', why: 'الترتيب: My name is Nour.'),
      Q(id: 'A1q4', type: 'type', promptAr: 'اكمل: ___ to meet you. (كلمة معناها لطيف)', answer: 'nice', accept: ['Nice'], why: 'Nice to meet you = تشرفنا / سعيد بلقائك.'),
      Q(id: 'A1q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'morning', choices: ['morning', 'evening', 'night'], answer: 'morning', why: 'morning = صباح.'),
      Q(id: 'A1q6', type: 'mcq', promptAr: '"Take care" معناها:', choices: ['خلي بالك من نفسك', 'خد بالك من العربية', 'اعمل حسابك'], answer: 'خلي بالك من نفسك', why: 'Take care بتتقال عند الوداع.'),
    ],
    speak: ['Nice to meet you.', 'I am from Egypt.', 'I live in Alexandria.'],
  ),
  Unit(
    id: 'A2', level: 'A1', titleAr: 'يومك وروتينك', titleEn: 'Daily routine',
    vocab: [
      Vocab('wake up', 'يصحى', 'I wake up at seven.'),
      Vocab('breakfast', 'الفطار', 'I eat breakfast at eight.'),
      Vocab('work', 'شغل / يشتغل', 'I work in a bank.'),
      Vocab('go', 'يروح', 'I go to work by bus.'),
      Vocab('eat', 'ياكل', 'We eat dinner together.'),
      Vocab('drink', 'يشرب', 'She drinks tea in the morning.'),
      Vocab('sleep', 'ينام', 'I sleep at eleven.'),
      Vocab('evening', 'مساء', 'I watch TV in the evening.'),
    ],
    grammar: Grammar(
      'المضارع البسيط: Present Simple',
      'بنستخدمه للعادات والروتين. مع he وshe وit الفعل بياخد s في الآخر: She works. في السؤال والنفي بنستخدم do/does: Do you work? He does not eat meat.',
      ['I wake up at seven.', 'She works in a bank.', 'He eats breakfast at eight.', 'Do you drink tea?'],
    ),
    idioms: [
      Idiom('Sounds good', 'فكرة كويسة / تمام — رد على اقتراح', "Let's meet at 7. Sounds good!"),
      Idiom('Never mind', 'لا يهمك / خلاص', "I can't find my keys. Never mind, I have a spare."),
    ],
    reading: Reading(
      'Omar wakes up at seven every day. He eats breakfast and drinks tea. He goes to work by bus. He works in a bank. In the evening, he eats dinner with his family and watches TV. He sleeps at eleven.',
      [
        Q(id: 'A2r1', type: 'mcq', promptAr: 'How does Omar go to work?', choices: ['By bus', 'By car', 'By train'], answer: 'By bus', why: 'مكتوب: He goes to work by bus.'),
        Q(id: 'A2r2', type: 'mcq', promptAr: 'When does Omar sleep?', choices: ['At eleven', 'At seven', 'At eight'], answer: 'At eleven', why: 'مكتوب: He sleeps at eleven.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Mona', 'What time do you wake up, Nour?'),
        DialogueLine('Nour', 'I wake up at seven. And you?'),
        DialogueLine('Mona', 'I wake up at six. I go to work by metro.'),
        DialogueLine('Nour', 'Do you drink coffee in the morning?'),
        DialogueLine('Mona', 'Yes, always! One coffee before work.'),
      ],
      [
        Q(id: 'A2d1', type: 'mcq', promptAr: 'منى سألتك "What time do you wake up?" تجاوب تقول:', choices: ['I wake up at seven.', 'I am waking now yesterday.', 'Seven is waking up.'], answer: 'I wake up at seven.', why: 'سؤال عن العادة: مضارع بسيط + at + الساعة.'),
      ],
    ),
    writing: Writing(
      'اكتب 3 جمل عن يومك: امتى بتصحى، وبتفطر إيه، وبتنام امتى.',
      'I wake up at seven. I eat eggs and drink tea for breakfast. I sleep at eleven.',
    ),
    quiz: [
      Q(id: 'A2q1', type: 'mcq', promptAr: 'She ___ up at seven.', choices: ['wakes', 'wake', 'waking'], answer: 'wakes', why: 'مع she الفعل بياخد s.'),
      Q(id: 'A2q2', type: 'mcq', promptAr: '___ you drink tea?', choices: ['Do', 'Does', 'Are'], answer: 'Do', why: 'Do مع you في السؤال.'),
      Q(id: 'A2q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['breakfast', 'I', 'at', 'eat', 'eight'], answer: 'I eat breakfast at eight', why: 'الترتيب: I eat breakfast at eight.'),
      Q(id: 'A2q4', type: 'type', promptAr: 'اكمل: I ___ TV in the evening. (يتفرج)', answer: 'watch', why: 'watch TV = يتفرج على التلفزيون.'),
      Q(id: 'A2q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'sleep', choices: ['sleep', 'slip', 'sheep'], answer: 'sleep', why: 'sleep = ينام.'),
      Q(id: 'A2q6', type: 'mcq', promptAr: 'صاحبك اقترح "Let\'s meet at 7" — تقول "Sounds good" يعني:', choices: ['فكرة كويسة', 'الصوت عالي', 'مش هينفع'], answer: 'فكرة كويسة', why: 'Sounds good = موافق، فكرة حلوة.'),
    ],
    speak: ['I wake up at seven.', 'I go to work by bus.', 'I drink tea in the morning.'],
  ),
  Unit(
    id: 'A3', level: 'A2', titleAr: 'الأماكن والاتجاهات', titleEn: 'Places and directions',
    vocab: [
      Vocab('street', 'شارع', 'Our street is quiet.'),
      Vocab('bank', 'بنك', 'The bank is next to the pharmacy.'),
      Vocab('hospital', 'مستشفى', 'The hospital is far from here.'),
      Vocab('near', 'قريب', 'Is there a bank near here?'),
      Vocab('far', 'بعيد', 'The airport is far.'),
      Vocab('left', 'شمال / يسار', 'Turn left at the corner.'),
      Vocab('right', 'يمين', 'The bank is on your right.'),
      Vocab('straight', 'على طول', 'Go straight for two minutes.'),
    ],
    grammar: Grammar(
      'There is / There are وحروف المكان',
      'There is للمفرد وthere are للجمع: There is a bank. There are two hospitals. حروف المكان المهمة: next to جنب، between بين، in front of قدام، behind ورا، on your right على يمينك.',
      ['There is a bank near my house.', 'There are two hospitals in the city.', 'The bank is next to the pharmacy.'],
    ),
    idioms: [
      Idiom('Excuse me', 'لو سمحت / عن إذنك — قبل ما تسأل حد', 'Excuse me, where is the bank?'),
      Idiom("I'm lost", 'أنا تائه / مش عارف أنا فين', "I'm lost. Can you help me?"),
    ],
    reading: Reading(
      'Our street is small and quiet. There is a bank next to the pharmacy. There are two cafes near my house. The hospital is far, but the school is near. I like my street.',
      [
        Q(id: 'A3r1', type: 'mcq', promptAr: 'Where is the bank?', choices: ['Next to the pharmacy', 'Next to the school', 'Behind the hospital'], answer: 'Next to the pharmacy', why: 'مكتوب: a bank next to the pharmacy.'),
        Q(id: 'A3r2', type: 'mcq', promptAr: 'What is far?', choices: ['The hospital', 'The school', 'The cafe'], answer: 'The hospital', why: 'مكتوب: The hospital is far.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Nour', 'Excuse me, is there a bank near here?'),
        DialogueLine('Man', 'Yes. Go straight, then turn left at the corner.'),
        DialogueLine('Nour', 'Is it far?'),
        DialogueLine('Man', 'No, two minutes. It is on your right, next to the pharmacy.'),
        DialogueLine('Nour', 'Thank you very much!'),
        DialogueLine('Man', "You're welcome."),
      ],
      [
        Q(id: 'A3d1', type: 'mcq', promptAr: 'عايز تسأل عن مكان البنك. تبدأ بإيه؟', choices: ['Excuse me, is there a bank near here?', 'Bank where now?', 'You are a bank?'], answer: 'Excuse me, is there a bank near here?', why: 'Is there...؟ للسؤال عن وجود مكان.'),
      ],
    ),
    writing: Writing(
      'اكتب جملتين عن شارعك أو منطقتك.\nUse: There is / There are',
      'There is a supermarket near my house. There are two schools in my street.',
    ),
    quiz: [
      Q(id: 'A3q1', type: 'mcq', promptAr: 'There ___ a hospital near here.', choices: ['is', 'are', 'am'], answer: 'is', why: 'There is للمفرد.'),
      Q(id: 'A3q2', type: 'mcq', promptAr: 'The bank is ___ the pharmacy. (جنب)', choices: ['next to', 'between', 'far'], answer: 'next to', why: 'next to = جنب / بجوار.'),
      Q(id: 'A3q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['is', 'There', 'bank', 'a', 'here', 'near'], answer: 'There is a bank near here', why: 'الترتيب: There is a bank near here.'),
      Q(id: 'A3q4', type: 'type', promptAr: 'اكمل: Turn ___ at the corner. (شمال)', answer: 'left', why: 'left = شمال / يسار.'),
      Q(id: 'A3q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'street', choices: ['street', 'straight', 'sweet'], answer: 'street', why: 'street = شارع.'),
      Q(id: 'A3q6', type: 'mcq', promptAr: '"I\'m lost" معناها:', choices: ['أنا تائه', 'أنا مشغول', 'أنا زعلان'], answer: 'أنا تائه', why: 'lost = تائه، مش عارف الطريق.'),
    ],
    speak: ['Is there a bank near here?', 'Turn left at the corner.', 'Go straight for two minutes.'],
  ),
  Unit(
    id: 'A4', level: 'A2', titleAr: 'اللي حصل إمبارح', titleEn: 'The past',
    vocab: [
      Vocab('yesterday', 'إمبارح', 'I visited my family yesterday.'),
      Vocab('visit', 'يزور', 'We visited grandma last week.'),
      Vocab('call', 'يتصل بـ', 'I called my friend yesterday.'),
      Vocab('play', 'يلعب', 'The kids played football.'),
      Vocab('watch', 'يتفرج على', 'We watched a movie last night.'),
      Vocab('cook', 'يطبخ', 'She cooked dinner yesterday.'),
      Vocab('clean', 'ينضّف', 'I cleaned my room in the morning.'),
      Vocab('last week', 'الأسبوع اللي فات', 'Last week we visited Luxor.'),
    ],
    grammar: Grammar(
      'الماضي البسيط: الفعل المنتظم + ed',
      'للحاجات اللي خلصت في وقت محدد في الماضي (إمبارح، الأسبوع اللي فات) بنضيف ed للفعل: visit → visited، call → called، play → played. لاحظ: الفعل اللي بينتهي بـ e بنضيف d بس، واللي بينتهي بحرف متحرك بعده ساكن زي stop بنضاعف الحرف الأخير: stopped.',
      ['I visited my family yesterday.', 'She cooked dinner.', 'We watched a movie last night.'],
    ),
    idioms: [
      Idiom('Long time no see', 'وحشتني / من زمان ما شفتكش', 'Hey Omar! Long time no see!'),
      Idiom('No way!', 'مستحيل! — تعجب أو رفض', "He ate 10 burgers? No way!"),
    ],
    reading: Reading(
      'Yesterday was a nice day. I woke up early and cleaned my room. In the afternoon, I called my friend Karim. We played football in the street. In the evening, we watched a movie. I liked it a lot.',
      [
        Q(id: 'A4r1', type: 'mcq', promptAr: 'Who did he call?', choices: ['Karim', 'Omar', 'His teacher'], answer: 'Karim', why: 'مكتوب: I called my friend Karim.'),
        Q(id: 'A4r2', type: 'mcq', promptAr: 'What did they do in the evening?', choices: ['Watched a movie', 'Played football', 'Cleaned the room'], answer: 'Watched a movie', why: 'مكتوب: In the evening, we watched a movie.'),
      ],
    ),
    dialogue: Dialogue(
      [
        DialogueLine('Karim', 'Hey Nour! Long time no see!'),
        DialogueLine('Nour', 'Karim! How are you?'),
        DialogueLine('Karim', "Good! What did you do yesterday?"),
        DialogueLine('Nour', 'I cleaned my room and watched a movie. You?'),
        DialogueLine('Karim', 'I visited my grandma. She cooked my favorite food!'),
      ],
      [
        Q(id: 'A4d1', type: 'mcq', promptAr: 'عايز تسأل صاحبك عمل إيه إمبارح. تقول:', choices: ['What did you do yesterday?', 'What you do yesterday?', 'What are you do yesterday?'], answer: 'What did you do yesterday?', why: 'في الماضي بنسأل بـ did + المصدر.'),
      ],
    ),
    writing: Writing(
      'اكتب 3 جمل عن اللي عملته إمبارح باستخدام أفعال ماضي من الدرس.',
      'Yesterday I called my friend. We played football. In the evening, I cooked dinner.',
    ),
    quiz: [
      Q(id: 'A4q1', type: 'mcq', promptAr: 'I ___ my friend yesterday.', choices: ['visited', 'visit', 'visiting'], answer: 'visited', why: 'ماضي منتظم: visit + ed.'),
      Q(id: 'A4q2', type: 'mcq', promptAr: 'We ___ a movie last night.', choices: ['watched', 'watch', 'watches'], answer: 'watched', why: 'last night = ماضي: watched.'),
      Q(id: 'A4q3', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['cooked', 'She', 'dinner', 'yesterday'], answer: 'She cooked dinner yesterday', why: 'الترتيب: She cooked dinner yesterday.'),
      Q(id: 'A4q4', type: 'type', promptAr: 'اكمل بالماضي: I ___ my mother yesterday. (call)', answer: 'called', why: 'call في الماضي = called.'),
      Q(id: 'A4q5', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'yesterday', choices: ['yesterday', 'tomorrow', 'today'], answer: 'yesterday', why: 'yesterday = إمبارح.'),
      Q(id: 'A4q6', type: 'mcq', promptAr: '"No way!" معناها:', choices: ['مستحيل!', 'ممنوع تعدي', 'الطريق مقفول'], answer: 'مستحيل!', why: 'No way تعبير عن التعجب أو الرفض.'),
    ],
    speak: ['What did you do yesterday?', 'I called my friend.', 'We watched a movie last night.'],
  ),
];
