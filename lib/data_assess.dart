import 'models.dart';

/// 30 placement questions, 5 per CEFR band (A1, A2, B1, B2, C1, C2) in that order.
const assessmentQs = <Q>[
  // A1
  Q(id: 'as1', type: 'mcq', promptAr: 'She ___ a doctor.', choices: ['is', 'am', 'are'], answer: 'is', why: 'is مع she/he/it.'),
  Q(id: 'as2', type: 'mcq', promptAr: '___ you like coffee?', choices: ['Do', 'Does', 'Is'], answer: 'Do', why: 'Do مع you في السؤال.'),
  Q(id: 'as3', type: 'mcq', promptAr: 'معنى "breakfast":', choices: ['الفطار', 'الغدا', 'العشا'], answer: 'الفطار', why: 'breakfast = الفطار.'),
  Q(id: 'as4', type: 'mcq', promptAr: 'There ___ two chairs in the room.', choices: ['are', 'is', 'am'], answer: 'are', why: 'chairs جمع: there are.'),
  Q(id: 'as5', type: 'mcq', promptAr: 'I ___ swim, but I can\'t drive.', choices: ['can', 'cans', 'am'], answer: 'can', why: 'can + فعل.'),
  // A2
  Q(id: 'as6', type: 'mcq', promptAr: 'Cairo is ___ than Alexandria.', choices: ['bigger', 'biggest', 'more big'], answer: 'bigger', why: 'big + er + than.'),
  Q(id: 'as7', type: 'mcq', promptAr: 'Look at those clouds! It ___ rain.', choices: ['is going to', 'will to', 'goes to'], answer: 'is going to', why: 'فيه دليل دلوقتي: going to.'),
  Q(id: 'as8', type: 'mcq', promptAr: 'How ___ sugar do you need?', choices: ['much', 'many', 'few'], answer: 'much', why: 'sugar غير معدود.'),
  Q(id: 'as9', type: 'mcq', promptAr: 'I ___ TV when he called.', choices: ['was watching', 'watch', 'am watching'], answer: 'was watching', why: 'past continuous.'),
  Q(id: 'as10', type: 'mcq', promptAr: 'You ___ see a doctor. You look ill.', choices: ['should', 'must to', 'are'], answer: 'should', why: 'should للنصيحة.'),
  // B1
  Q(id: 'as11', type: 'mcq', promptAr: 'She has lived here ___ 2019.', choices: ['since', 'for', 'at'], answer: 'since', why: 'since مع نقطة بداية.'),
  Q(id: 'as12', type: 'mcq', promptAr: 'If I ___ rich, I would travel the world.', choices: ['were', 'am', 'will be'], answer: 'were', why: 'second conditional.'),
  Q(id: 'as13', type: 'mcq', promptAr: 'The bridge ___ in 1998.', choices: ['was built', 'built', 'is build'], answer: 'was built', why: 'passive.'),
  Q(id: 'as14', type: 'mcq', promptAr: 'When we arrived, the film ___ already started.', choices: ['had', 'has', 'was'], answer: 'had', why: 'past perfect.'),
  Q(id: 'as15', type: 'mcq', promptAr: 'He has been working here ___ ten years.', choices: ['for', 'since', 'from'], answer: 'for', why: 'for + مدة.'),
  // B2
  Q(id: 'as16', type: 'mcq', promptAr: 'I wish I ___ harder for the exam last year.', choices: ['had studied', 'studied', 'would study'], answer: 'had studied', why: 'wish + past perfect.'),
  Q(id: 'as17', type: 'mcq', promptAr: 'By this time tomorrow, I ___ the report.', choices: ['will have finished', 'will finish', 'finish'], answer: 'will have finished', why: 'future perfect.'),
  Q(id: 'as18', type: 'mcq', promptAr: 'If I had known, I ___ have helped you.', choices: ['would', 'will', 'had'], answer: 'would', why: 'third conditional.'),
  Q(id: 'as19', type: 'mcq', promptAr: 'We had been driving for hours ___ we got lost.', choices: ['when', 'while then', 'that'], answer: 'when', why: 'narrative tenses.'),
  Q(id: 'as20', type: 'mcq', promptAr: 'The man ___ car was stolen called the police.', choices: ['whose', 'who', 'which'], answer: 'whose', why: 'whose للملكية.'),
  // C1
  Q(id: 'as21', type: 'mcq', promptAr: 'Rarely ___ such talent.', choices: ['do we see', 'we see', 'we do see'], answer: 'do we see', why: 'inversion بعد rarely.'),
  Q(id: 'as22', type: 'mcq', promptAr: 'No sooner had she left ___ he called.', choices: ['than', 'when', 'then'], answer: 'than', why: 'no sooner ... than.'),
  Q(id: 'as23', type: 'mcq', promptAr: 'It was Sara ___ told me the news.', choices: ['who', 'what', 'whose'], answer: 'who', why: 'cleft sentence.'),
  Q(id: 'as24', type: 'mcq', promptAr: 'You ___ have bought a gift. It was not necessary.', choices: ['needn\'t', 'mustn\'t to', 'shouldn\'t to'], answer: 'needn\'t', why: 'needn\'t have + III.'),
  Q(id: 'as25', type: 'mcq', promptAr: 'Prices ___ to be rising. (hedging)', choices: ['appear', 'appears', 'appearing'], answer: 'appear', why: 'appear to be.'),
  // C2
  Q(id: 'as26', type: 'mcq', promptAr: 'I recommend that she ___ a specialist.', choices: ['see', 'sees', 'saw'], answer: 'see', why: 'subjunctive.'),
  Q(id: 'as27', type: 'mcq', promptAr: '___ it not for your help, I would have failed.', choices: ['Were', 'Had', 'Was'], answer: 'Were', why: 'Were it not for.'),
  Q(id: 'as28', type: 'mcq', promptAr: 'He likes tea, and so ___ I.', choices: ['do', 'does', 'am'], answer: 'do', why: 'so do I.'),
  Q(id: 'as29', type: 'mcq', promptAr: 'Calling a disaster "a minor setback" is an ___.', choices: ['understatement', 'euphemism', 'exaggeration'], answer: 'understatement', why: 'تخفيف المعنى.'),
  Q(id: 'as30', type: 'mcq', promptAr: '"Be that as it may" نفس معنى:', choices: ['مهما كان الأمر', 'مهما حصل غدًا', 'لو حصل ذلك'], answer: 'مهما كان الأمر', why: 'concession.'),
];

const kBands = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

/// Returns the highest CEFR band passed in sequence (3 of 5 correct), min A1.
String levelFromAnswers(List<bool> correct) {
  var level = 'A1';
  for (var b = 0; b < 6; b++) {
    final from = b * 5;
    if (from + 5 > correct.length) break;
    final n = correct.sublist(from, from + 5).where((c) => c).length;
    if (n >= 3) {
      level = kBands[b];
    } else {
      break;
    }
  }
  return level;
}
