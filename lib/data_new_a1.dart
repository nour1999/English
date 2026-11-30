import 'models.dart';

const unitsNewA1 = <Unit>[
  Unit(
    id: 'a1n01', level: 'A1', titleAr: 'عيلتي', titleEn: 'My family',
    vocab: [
      Vocab('mother', 'أم', 'My mother is a teacher.'),
      Vocab('father', 'أب', 'My father works in a bank.'),
      Vocab('brother', 'أخ', 'I have one brother.'),
      Vocab('sister', 'أخت', 'My sister is ten years old.'),
      Vocab('grandfather', 'جد', 'My grandfather lives in Cairo.'),
      Vocab('grandmother', 'جدة', 'My grandmother cooks very well.'),
      Vocab('son', 'ابن', 'Their son is a student.'),
      Vocab('daughter', 'بنت (ابنة)', 'She has a daughter.'),
    ],
    grammar: Grammar('have / has', 'للمفرد الغايب (he/she/it) بنقول has. وللباقي have.', ['I have a brother.', 'She has two sisters.', 'They have a big family.']),
    idioms: [
      Idiom('family first', 'العيلة أولًا', 'For me, family first.'),
      Idiom('like father, like son', 'ابن أبيه', 'He is funny, like father, like son.'),
    ],
    reading: Reading('My name is Omar. I have a small family. My father is a doctor and my mother is a teacher. I have one sister. Her name is Laila. She is twelve years old. We live in Alexandria. On Fridays, we visit my grandmother.', [
      Q(id: 'a1n01r1', type: 'mcq', promptAr: 'What is Omar\'s father?', choices: ['A doctor', 'A teacher', 'A student'], answer: 'A doctor', why: 'الأب دكتور حسب النص.'),
      Q(id: 'a1n01r2', type: 'mcq', promptAr: 'When do they visit the grandmother?', choices: ['On Fridays', 'On Mondays', 'Every night'], answer: 'On Fridays', why: 'النص بيقول On Fridays.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Ali', 'Do you have any brothers or sisters?'),
      DialogueLine('Mona', 'Yes, I have a brother and a sister.'),
      DialogueLine('Ali', 'How old is your brother?'),
      DialogueLine('Mona', 'He is fifteen. My sister is nine.'),
    ], [
      Q(id: 'a1n01d1', type: 'mcq', promptAr: 'علي سأل: How old is your brother? ترد:', choices: ['He is fifteen.', 'He have fifteen.', 'Fifteen is he.'], answer: 'He is fifteen.', why: 'السن بنقولها بـ is مش have.'),
    ]),
    writing: Writing('اكتب 3 جمل عن عيلتك.', 'I have a small family. My father is an engineer. I have one brother.'),
    quiz: [
      Q(id: 'a1n01q1', type: 'mcq', promptAr: 'She ___ two sisters.', choices: ['has', 'have', 'is'], answer: 'has', why: 'she بتاخد has.'),
      Q(id: 'a1n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['brother', 'I', 'one', 'have'], answer: 'I have one brother', why: 'have مع I.'),
      Q(id: 'a1n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: أم', answer: 'mother', accept: ['mother', 'mom'], why: 'أم = mother.'),
      Q(id: 'a1n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'grandfather', choices: ['grandfather', 'grandmother', 'father'], answer: 'grandfather', why: 'grandfather = جد.'),
      Q(id: 'a1n01q5', type: 'mcq', promptAr: 'معنى sister:', choices: ['أخت', 'أخ', 'أم'], answer: 'أخت', why: 'sister = أخت.'),
      Q(id: 'a1n01q6', type: 'mcq', promptAr: 'They ___ a big family.', choices: ['have', 'has', 'are has'], answer: 'have', why: 'they بتاخد have.'),
    ],
    speak: ['I have a small family.', 'My mother is a teacher.', 'She has two sisters.'],
  ),
  Unit(
    id: 'a1n02', level: 'A1', titleAr: 'الأرقام والأسعار', titleEn: 'Numbers and prices',
    vocab: [
      Vocab('one hundred', 'مية', 'The book is one hundred pounds.'),
      Vocab('twenty', 'عشرين', 'I have twenty pounds.'),
      Vocab('fifty', 'خمسين', 'This shirt is fifty pounds.'),
      Vocab('cheap', 'رخيص', 'This bag is cheap.'),
      Vocab('expensive', 'غالي', 'That phone is expensive.'),
      Vocab('how much', 'بكام', 'How much is this?'),
      Vocab('pay', 'يدفع', 'I pay by card.'),
      Vocab('change', 'الباقي', 'Here is your change.'),
    ],
    grammar: Grammar('How much is / are...?', 'للسؤال عن السعر. المفرد is والجمع are.', ['How much is this shirt?', 'How much are these shoes?', 'It is fifty pounds.']),
    idioms: [
      Idiom('a good deal', 'صفقة كويسة', 'This is a good deal.'),
      Idiom('too expensive', 'غالي أوي', 'It is too expensive for me.'),
    ],
    reading: Reading('Nada goes to the market on Saturday. She buys apples and bread. The apples are twenty pounds. The bread is five pounds. She pays with a fifty-pound note and gets her change.', [
      Q(id: 'a1n02r1', type: 'mcq', promptAr: 'How much is the bread?', choices: ['Five pounds', 'Twenty pounds', 'Fifty pounds'], answer: 'Five pounds', why: 'النص: the bread is five pounds.'),
      Q(id: 'a1n02r2', type: 'mcq', promptAr: 'What does Nada get back?', choices: ['Her change', 'A bag', 'Apples'], answer: 'Her change', why: 'بتاخد الباقي.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Seller', 'Good morning. Can I help you?'),
      DialogueLine('Nada', 'Yes. How much are these apples?'),
      DialogueLine('Seller', 'They are twenty pounds a kilo.'),
      DialogueLine('Nada', 'OK, one kilo please.'),
    ], [
      Q(id: 'a1n02d1', type: 'mcq', promptAr: 'للجمع بنسأل:', choices: ['How much are these apples?', 'How much is these apples?', 'How many is apples?'], answer: 'How much are these apples?', why: 'apples جمع فنقول are.'),
    ]),
    writing: Writing('اكتب حوار قصير في محل.', 'How much is this bag? It is one hundred pounds. It is expensive. Thank you.'),
    quiz: [
      Q(id: 'a1n02q1', type: 'mcq', promptAr: 'How much ___ this shirt?', choices: ['is', 'are', 'am'], answer: 'is', why: 'shirt مفرد.'),
      Q(id: 'a1n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['this', 'much', 'is', 'How'], answer: 'How much is this', why: 'ترتيب سؤال السعر.'),
      Q(id: 'a1n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: رخيص', answer: 'cheap', accept: ['cheap'], why: 'رخيص = cheap.'),
      Q(id: 'a1n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'twenty', choices: ['twenty', 'fifty', 'hundred'], answer: 'twenty', why: 'twenty = عشرين.'),
      Q(id: 'a1n02q5', type: 'mcq', promptAr: 'عكس cheap:', choices: ['expensive', 'small', 'good'], answer: 'expensive', why: 'عكس رخيص غالي.'),
      Q(id: 'a1n02q6', type: 'mcq', promptAr: 'How much ___ these shoes?', choices: ['are', 'is', 'be'], answer: 'are', why: 'shoes جمع.'),
    ],
    speak: ['How much is this?', 'It is fifty pounds.', 'That is too expensive.'],
  ),
  Unit(
    id: 'a1n03', level: 'A1', titleAr: 'الأكل والشرب', titleEn: 'Food and drink',
    vocab: [
      Vocab('breakfast', 'فطار', 'I eat breakfast at seven.'),
      Vocab('lunch', 'غدا', 'We have lunch at two.'),
      Vocab('dinner', 'عشا', 'Dinner is ready.'),
      Vocab('water', 'مية', 'I drink water every day.'),
      Vocab('tea', 'شاي', 'She likes tea.'),
      Vocab('rice', 'رز', 'I like rice and chicken.'),
      Vocab('hungry', 'جعان', 'I am hungry.'),
      Vocab('thirsty', 'عطشان', 'He is thirsty.'),
    ],
    grammar: Grammar('I like / I would like', 'like للحاجة اللي بتحبها دايمًا. would like للطلب بأدب.', ['I like tea.', 'I would like a coffee, please.', 'She likes rice.']),
    idioms: [
      Idiom('a piece of cake', 'سهل جدًا', 'The test is a piece of cake.'),
      Idiom('eat out', 'ياكل برة', 'We eat out on Fridays.'),
    ],
    reading: Reading('Karim has a simple breakfast. He drinks tea and eats bread with cheese. For lunch, he likes rice and chicken. In the evening, he is thirsty, so he drinks water. He does not like coffee.', [
      Q(id: 'a1n03r1', type: 'mcq', promptAr: 'What does Karim drink in the morning?', choices: ['Tea', 'Coffee', 'Juice'], answer: 'Tea', why: 'بيشرب شاي في الفطار.'),
      Q(id: 'a1n03r2', type: 'mcq', promptAr: 'Does Karim like coffee?', choices: ['No, he does not', 'Yes, he does', 'Only at lunch'], answer: 'No, he does not', why: 'النص: He does not like coffee.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Waiter', 'Hello. What would you like?'),
      DialogueLine('Karim', 'I would like rice and chicken, please.'),
      DialogueLine('Waiter', 'Anything to drink?'),
      DialogueLine('Karim', 'Water, please. I am thirsty.'),
    ], [
      Q(id: 'a1n03d1', type: 'mcq', promptAr: 'لطلب أدب بنقول:', choices: ['I would like water, please.', 'Give water.', 'I water want.'], answer: 'I would like water, please.', why: 'would like طلب مؤدب.'),
    ]),
    writing: Writing('اكتب عن فطارك.', 'I eat breakfast at eight. I like tea and bread. I do not like coffee.'),
    quiz: [
      Q(id: 'a1n03q1', type: 'mcq', promptAr: 'I am ___. I want water.', choices: ['thirsty', 'hungry', 'happy'], answer: 'thirsty', why: 'عايز مية = عطشان.'),
      Q(id: 'a1n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['some', 'like', 'I', 'would', 'tea'], answer: 'I would like some tea', why: 'would like للطلب.'),
      Q(id: 'a1n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: غدا', answer: 'lunch', accept: ['lunch'], why: 'غدا = lunch.'),
      Q(id: 'a1n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'breakfast', choices: ['breakfast', 'dinner', 'lunch'], answer: 'breakfast', why: 'breakfast = فطار.'),
      Q(id: 'a1n03q5', type: 'mcq', promptAr: 'She ___ tea.', choices: ['likes', 'like', 'liking'], answer: 'likes', why: 'she + likes.'),
      Q(id: 'a1n03q6', type: 'mcq', promptAr: 'معنى hungry:', choices: ['جعان', 'عطشان', 'تعبان'], answer: 'جعان', why: 'hungry = جعان.'),
    ],
    speak: ['I would like some water.', 'I am hungry.', 'She likes tea.'],
  ),
];
