import 'models.dart';

const unitsNewC2 = <Unit>[
  Unit(
    id: 'c2n01', level: 'C2', titleAr: 'المضارع الافتراضي', titleEn: 'The subjunctive and formal demands',
    vocab: [
      Vocab('insist', 'يصر', 'She insisted that he apologise.'),
      Vocab('demand', 'يطالب', 'They demanded that the law be changed.'),
      Vocab('recommend', 'يوصي', 'I recommend that she see a doctor.'),
      Vocab('propose', 'يقترح', 'He proposed that the meeting be postponed.'),
      Vocab('essential', 'ضروري', 'It is essential that everyone be present.'),
      Vocab('vital', 'حيوي', 'It is vital that he attend.'),
      Vocab('were it not for', 'لولا', 'Were it not for you, I would have failed.'),
      Vocab('lest', 'خشية أن', 'He spoke softly lest he wake the baby.'),
    ],
    grammar: Grammar('Subjunctive', 'بعد insist وdemand وrecommend وpropose وit is essential that بنستخدم الفعل في صورته الأساسية من غير s: I suggest that he go. It is essential that she be informed. وفي الرسمي: Were it not for... بمعنى لولا.', ['I recommend that she see a doctor.', 'It is essential that everyone be present.', 'Were it not for your help, I would have failed.']),
    idioms: [
      Idiom('come what may', 'مهما حصل', 'Come what may, I will support you.'),
      Idiom('be that as it may', 'مهما كان', 'Be that as it may, the decision stands.'),
    ],
    reading: Reading('The board demanded that the director resign immediately. Lawyers recommended that the company issue a public statement, while the chairman insisted that no decision be made until the audit was complete. Were it not for the whistle-blower, the irregularities might never have come to light.', [
      Q(id: 'c2n01r1', type: 'mcq', promptAr: 'What did the board demand?', choices: ['That the director resign', 'That the audit start', 'That the statement be delayed'], answer: 'That the director resign', why: 'demanded that ... resign.'),
      Q(id: 'c2n01r2', type: 'mcq', promptAr: 'What does "Were it not for the whistle-blower" imply?', choices: ['Without the whistle-blower the truth might not have emerged', 'The whistle-blower was dismissed', 'The whistle-blower was wrong'], answer: 'Without the whistle-blower the truth might not have emerged', why: 'لولا.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Chair', 'It is essential that every member be present.'),
      DialogueLine('Member', 'I propose that the vote be postponed.'),
      DialogueLine('Chair', 'I insist that we proceed.'),
      DialogueLine('Member', 'Be that as it may, I object.'),
    ], [
      Q(id: 'c2n01d1', type: 'mcq', promptAr: 'الصيغة الصحيحة؟', choices: ['I propose that the vote be postponed.', 'I propose that the vote is postponed to be.', 'I propose that the vote postponed.'], answer: 'I propose that the vote be postponed.', why: 'be بعد propose that.'),
    ]),
    writing: Writing('اكتب جملتين رسميتين بالـsubjunctive.', 'I recommend that he see a specialist. It is essential that the report be submitted today.'),
    quiz: [
      Q(id: 'c2n01q1', type: 'mcq', promptAr: 'I suggest that he ___ a doctor.', choices: ['see', 'sees', 'saw'], answer: 'see', why: 'subjunctive: من غير s.'),
      Q(id: 'c2n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['everyone', 'is', 'be', 'It', 'that', 'essential', 'present'], answer: 'It is essential that everyone be present', why: 'subjunctive.'),
      Q(id: 'c2n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: لولا (Were it ... for)', answer: 'not', accept: ['not'], why: 'Were it not for.'),
      Q(id: 'c2n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'recommend', choices: ['recommend', 'demand', 'insist'], answer: 'recommend', why: 'recommend = يوصي.'),
      Q(id: 'c2n01q5', type: 'mcq', promptAr: 'The committee demanded that he ___ immediately.', choices: ['resign', 'resigns', 'resigned'], answer: 'resign', why: 'demand that + base form.'),
      Q(id: 'c2n01q6', type: 'mcq', promptAr: '___ it not for your help, I would have failed.', choices: ['Were', 'Had', 'Was'], answer: 'Were', why: 'Were it not for.'),
    ],
    speak: ['I recommend that she see a doctor.', 'It is essential that everyone be present.', 'Come what may, I will support you.'],
  ),
  Unit(
    id: 'c2n02', level: 'C2', titleAr: 'حذف واستبدال', titleEn: 'Ellipsis and substitution',
    vocab: [
      Vocab('likewise', 'كذلك', 'Likewise, she agreed.'),
      Vocab('the former', 'الأول', 'Of Ali and Sam, the former is older.'),
      Vocab('the latter', 'الأخير', 'The latter is more patient.'),
      Vocab('respectively', 'على الترتيب', 'They are 5 and 8 respectively.'),
      Vocab('do so', 'يفعل ذلك', 'She promised to help and did so.'),
      Vocab('so do I', 'وأنا كمان', 'He likes tea, and so do I.'),
      Vocab('neither do I', 'ولا أنا', 'I don\'t like it, and neither do I.'),
      Vocab('the same applies', 'ينطبق نفس الشيء', 'The same applies to them.'),
    ],
    grammar: Grammar('Ellipsis and substitution', 'في الإنجليزية المتقدمة بنتجنب التكرار: so do I، neither do I، did so، the former / the latter. She wanted to help and I did too. If you want to leave, you may (leave) now.', ['He likes tea, and so do I.', 'She promised to help and did so.', 'Of the two options, the latter is safer.']),
    idioms: [
      Idiom('likewise', 'كذلك', 'I enjoyed it, and likewise, my friend.'),
      Idiom('by the same token', 'بنفس المنطق', 'By the same token, we should also reconsider the plan.'),
    ],
    reading: Reading('Ali and Sam applied for the position. The former has ten years of experience; the latter has only three. Both were asked to prepare a presentation, and both did so. The interviewers rated their skills 8 and 9 respectively. If you asked who would be better, I\'d say Ali would, and so would the chairman.', [
      Q(id: 'c2n02r1', type: 'mcq', promptAr: 'Who has more experience?', choices: ['Ali', 'Sam', 'Both equally'], answer: 'Ali', why: 'the former = Ali.'),
      Q(id: 'c2n02r2', type: 'mcq', promptAr: 'What does "both did so" refer to?', choices: ['Prepared a presentation', 'Applied for the job', 'Rated the skills'], answer: 'Prepared a presentation', why: 'did so.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Rana', 'I love jazz.'),
      DialogueLine('Omar', 'So do I.'),
      DialogueLine('Rana', 'I can\'t stand loud music.'),
      DialogueLine('Omar', 'Neither can I.'),
    ], [
      Q(id: 'c2n02d1', type: 'mcq', promptAr: 'رد: I love jazz', choices: ['So do I.', 'So I do.', 'I do so.'], answer: 'So do I.', why: 'so + auxiliary + subject.'),
    ]),
    writing: Writing('اكتب جملتين بدون تكرار.', 'She wanted to leave and so did I. Of the two plans, the latter is cheaper.'),
    quiz: [
      Q(id: 'c2n02q1', type: 'mcq', promptAr: 'He likes tea, and so ___ I.', choices: ['do', 'does', 'am'], answer: 'do', why: 'so do I.'),
      Q(id: 'c2n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['options', 'the', 'Of', 'is', 'two', 'latter', 'the', 'safer'], answer: 'Of the two options the latter is safer', why: 'the latter.'),
      Q(id: 'c2n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: على الترتيب (r...)', answer: 'respectively', accept: ['respectively'], why: 'respectively.'),
      Q(id: 'c2n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'likewise', choices: ['likewise', 'otherwise', 'respectively'], answer: 'likewise', why: 'likewise = كذلك.'),
      Q(id: 'c2n02q5', type: 'mcq', promptAr: 'I don\'t like it, and ___ does she.', choices: ['neither', 'so', 'either'], answer: 'neither', why: 'neither does she.'),
      Q(id: 'c2n02q6', type: 'mcq', promptAr: 'She promised to help and ___ so.', choices: ['did', 'done', 'was'], answer: 'did', why: 'did so.'),
    ],
    speak: ['He likes tea, and so do I.', 'She promised to help and did so.', 'Of the two options, the latter is safer.'],
  ),
  Unit(
    id: 'c2n03', level: 'C2', titleAr: 'لغة مجازية وتلميح', titleEn: 'Figurative language and irony',
    vocab: [
      Vocab('understatement', 'تخفيف المعنى', 'Calling it a small problem was an understatement.'),
      Vocab('ironic', 'ساخر', 'It is ironic that he is late for a punctuality talk.'),
      Vocab('allude', 'يلمّح', 'She alluded to a previous argument.'),
      Vocab('euphemism', 'تعبير ملطف', '"Passed away" is a euphemism for died.'),
      Vocab('metaphor', 'استعارة', 'Time is a thief is a metaphor.'),
      Vocab('hyperbole', 'مبالغة', 'I have told you a million times is hyperbole.'),
      Vocab('tongue in cheek', 'بسخرية', 'He said it tongue in cheek.'),
      Vocab('subtle', 'دقيق', 'There was a subtle hint of criticism.'),
    ],
    grammar: Grammar('Figurative and implied meaning', 'C2 يعني تفهم المعنى الضمني والسخرية والمبالغة والاستعارة. مثال: That went well (بسخرية بعد فشل). Not bad (معناها كويس جدًا).', ['That went well, he said, after the disaster.', 'It was not a bad idea. (understatement)', 'She alluded to the incident without naming it.']),
    idioms: [
      Idiom('a storm in a teacup', 'زوبعة في فنجان', 'It was only a storm in a teacup.'),
      Idiom('the elephant in the room', 'المشكلة اللي محدش بيتكلم عنها', 'The budget is the elephant in the room.'),
    ],
    reading: Reading('When the project collapsed, Karim remarked, "Well, that went swimmingly," his tone tongue in cheek. His colleague, Dalia, alluded to the earlier warnings without naming anyone, a subtle reproach that did not go unnoticed. "It could have been smoother," the manager said, a classic understatement given the circumstances.', [
      Q(id: 'c2n03r1', type: 'mcq', promptAr: 'What does Karim\'s remark express?', choices: ['Irony', 'Praise', 'Anger'], answer: 'Irony', why: 'قال that went swimmingly بسخرية.'),
      Q(id: 'c2n03r2', type: 'mcq', promptAr: 'What is "It could have been smoother"?', choices: ['An understatement', 'An exaggeration', 'A promise'], answer: 'An understatement', why: 'understatement.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('A', 'How was the presentation?'),
      DialogueLine('B', 'Not bad at all.'),
      DialogueLine('A', 'Really? I thought it was a disaster.'),
      DialogueLine('B', 'Well, it was a bit of a mixed bag.'),
    ], [
      Q(id: 'c2n03d1', type: 'mcq', promptAr: 'Not bad at all غالبًا بتعني:', choices: ['Pretty good', 'Terrible', 'Neutral'], answer: 'Pretty good', why: 'understatement للمدح.'),
    ]),
    writing: Writing('اكتب جملتين فيهم تخفيف وسخرية.', 'It was not a bad result, in fact it was excellent. That went well, he said, looking at the mess.'),
    quiz: [
      Q(id: 'c2n03q1', type: 'mcq', promptAr: '"A small problem" for a major disaster is an ___.', choices: ['understatement', 'exaggeration', 'metaphor'], answer: 'understatement', why: 'تخفيف.'),
      Q(id: 'c2n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['to', 'alluded', 'without', 'the', 'She', 'it', 'naming', 'incident'], answer: 'She alluded to the incident without naming it', why: 'allude.'),
      Q(id: 'c2n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: مبالغة (h...)', answer: 'hyperbole', accept: ['hyperbole'], why: 'hyperbole.'),
      Q(id: 'c2n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'euphemism', choices: ['euphemism', 'metaphor', 'irony'], answer: 'euphemism', why: 'euphemism = تعبير ملطف.'),
      Q(id: 'c2n03q5', type: 'mcq', promptAr: '"Time is money" is a ___.', choices: ['metaphor', 'euphemism', 'hyperbole'], answer: 'metaphor', why: 'استعارة.'),
      Q(id: 'c2n03q6', type: 'mcq', promptAr: 'He said it ___ , so nobody took it seriously.', choices: ['tongue in cheek', 'tongue out', 'cheek in tongue'], answer: 'tongue in cheek', why: 'بسخرية.'),
    ],
    speak: ['She alluded to the incident.', 'It was a subtle reproach.', 'He said it tongue in cheek.'],
  ),
];
