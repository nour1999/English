import 'models.dart';

/// 12 placement questions: 0-3 easy, 4-7 medium, 8-11 hard.
const assessmentQs = <Q>[
  // Easy
  Q(id: 'as1', type: 'mcq', promptAr: 'She ___ a doctor.', choices: ['is', 'am', 'are'], answer: 'is', why: 'is بتيجي مع المفرد zai she/he/it.'),
  Q(id: 'as2', type: 'mcq', promptAr: '___ you like coffee?', choices: ['Do', 'Does', 'Is'], answer: 'Do', why: 'Do مع you في السؤال في المضارع البسيط.'),
  Q(id: 'as3', type: 'mcq', promptAr: 'أيه معنى كلمة "breakfast"؟', choices: ['الفطار', 'الغدا', 'العشا'], answer: 'الفطار', why: 'breakfast = الفطار، أول وجبة في اليوم.'),
  Q(id: 'as4', type: 'mcq', promptAr: 'لما حد يقولك "Thank you" ترد بـ:', choices: ["You're welcome", 'Good night', 'I am 26'], answer: "You're welcome", why: "You're welcome = العفو، الرد الطبيعي على الشكر."),
  // Medium
  Q(id: 'as5', type: 'mcq', promptAr: 'I ___ TV when he called.', choices: ['was watching', 'watch', 'am watching'], answer: 'was watching', why: 'حدث كان شغال في الماضي لما حصل حدث تاني: was watching.'),
  Q(id: 'as6', type: 'mcq', promptAr: 'She has lived here ___ 2019.', choices: ['since', 'for', 'at'], answer: 'since', why: 'since مع نقطة بداية محددة (2019)، وfor مع مدة.'),
  Q(id: 'as7', type: 'mcq', promptAr: 'أقرب معنى لكلمة "enormous":', choices: ['huge', 'tiny', 'slow'], answer: 'huge', why: 'enormous = ضخم جدًا، يعني huge.'),
  Q(id: 'as8', type: 'mcq', promptAr: '"It\'s a piece of cake" معناها:', choices: ['سهلة جدًا', 'حلوة جدًا', 'غالية جدًا'], answer: 'سهلة جدًا', why: 'piece of cake = حاجة سهلة أوي.'),
  // Hard
  Q(id: 'as9', type: 'mcq', promptAr: 'If I ___ rich, I would travel the world.', choices: ['were', 'am', 'will be'], answer: 'were', why: 'في الجملة التخيلية (if التانية) بنستخدم were مع كل الضمائر.'),
  Q(id: 'as10', type: 'mcq', promptAr: 'By this time tomorrow, I ___ the report.', choices: ['will have finished', 'will finish', 'finish'], answer: 'will have finished', why: 'المستقبل التام: الحاجة هتكون خلصت قبل وقت معين في المستقبل.'),
  Q(id: 'as11', type: 'mcq', promptAr: '"to postpone" معناها:', choices: ['يأجّل', 'يلغي', 'يقدّم'], answer: 'يأجّل', why: 'postpone = يأجّل لوقت تاني، مش يلغي.'),
  Q(id: 'as12', type: 'mcq', promptAr: '"to beat around the bush" معناها:', choices: ['يتكلم بلف ودوران', 'يضرب الشجرة', 'يحل المشكلة بسرعة'], answer: 'يتكلم بلف ودوران', why: 'يعني يتكلم كتير من غير ما يدخل في الموضوع.'),
];

/// Returns a CEFR level (A1, B1 or B2 for now) from the 12 answers (true = correct).
String levelFromAnswers(List<bool> correct) {
  int band(int from) => correct.sublist(from, from + 4).where((c) => c).length;
  final hard = band(8), mid = band(4);
  if (hard >= 3 && mid >= 2) return 'B2';
  if (mid >= 3) return 'B1';
  return 'A1';
}
