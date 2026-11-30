import 'models.dart';

const unitsNewB2 = <Unit>[
  Unit(
    id: 'b2n01', level: 'B2', titleAr: 'يا ريت ولو إني', titleEn: 'Wish and if only',
    vocab: [
      Vocab('wish', 'يتمنى', 'I wish I had more free time.'),
      Vocab('if only', 'يا ريت', 'If only I knew the answer.'),
      Vocab('regret', 'ندم', 'I regret saying that.'),
      Vocab('should have', 'كان المفروض', 'I should have called you.'),
      Vocab('mistake', 'غلطة', 'It was a big mistake.'),
      Vocab('chance', 'فرصة', 'I missed my chance.'),
      Vocab('turn back time', 'يرجع الزمن', 'I wish I could turn back time.'),
      Vocab('move on', 'يعدي', 'It is time to move on.'),
    ],
    grammar: Grammar('Wish and if only', 'wish + past simple لحاجة مش حقيقية دلوقتي (I wish I had a car). wish + past perfect لندم على الماضي (I wish I had studied). wish + would لشكوى من حد.', ['I wish I had more free time.', 'I wish I had studied harder.', 'I wish he would stop talking.']),
    idioms: [
      Idiom('cry over spilt milk', 'يبكي على اللبن المسكوب', 'There is no use crying over spilt milk.'),
      Idiom('learn the hard way', 'يتعلم بالطريقة الصعبة', 'I learnt it the hard way.'),
    ],
    reading: Reading('Kareem failed his driving test last week. "If only I had practised more," he says. "I wish I had listened to my instructor." His father tells him, "You should not regret too much. Mistakes teach us." Kareem decides to book a second test and practise every day.', [
      Q(id: 'b2n01r1', type: 'mcq', promptAr: 'What does Kareem regret?', choices: ['Not practising enough', 'Booking the test', 'Buying a car'], answer: 'Not practising enough', why: 'النص.'),
      Q(id: 'b2n01r2', type: 'mcq', promptAr: 'What does he decide to do?', choices: ['Practise every day', 'Give up', 'Change instructor'], answer: 'Practise every day', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Dina', 'I wish I had gone to the party.'),
      DialogueLine('Omar', 'If only you had called me.'),
      DialogueLine('Dina', 'I wish I had known earlier.'),
      DialogueLine('Omar', 'Next time, I will tell you.'),
    ], [
      Q(id: 'b2n01d1', type: 'mcq', promptAr: 'ندم على الماضي:', choices: ['I wish I had gone.', 'I wish I went yesterday.', 'I wish I will go.'], answer: 'I wish I had gone.', why: 'wish + past perfect.'),
    ]),
    writing: Writing('اكتب 3 جمل ندم.', 'I wish I had studied more. If only I had saved money. I wish I had called her.'),
    quiz: [
      Q(id: 'b2n01q1', type: 'mcq', promptAr: 'I wish I ___ a car. (دلوقتي)', choices: ['had', 'have', 'will have'], answer: 'had', why: 'wish + past simple.'),
      Q(id: 'b2n01q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['I', 'had', 'wish', 'studied', 'harder', 'I'], answer: 'I wish I had studied harder', why: 'wish + past perfect.'),
      Q(id: 'b2n01q3', type: 'type', promptAr: 'اكتب بالإنجليزي: ندم (اسم)', answer: 'regret', accept: ['regret'], why: 'ندم = regret.'),
      Q(id: 'b2n01q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'mistake', choices: ['mistake', 'chance', 'regret'], answer: 'mistake', why: 'mistake = غلطة.'),
      Q(id: 'b2n01q5', type: 'mcq', promptAr: 'I wish I ___ the exam yesterday. (ندم)', choices: ['had passed', 'passed', 'would pass'], answer: 'had passed', why: 'past perfect.'),
      Q(id: 'b2n01q6', type: 'mcq', promptAr: 'I wish he ___ stop talking. (شكوى)', choices: ['would', 'will', 'had'], answer: 'would', why: 'wish + would.'),
    ],
    speak: ['I wish I had more free time.', 'If only I had practised more.', 'I wish he would stop talking.'],
  ),
  Unit(
    id: 'b2n02', level: 'B2', titleAr: 'لو كان وكنت', titleEn: 'Third and mixed conditionals',
    vocab: [
      Vocab('would have', 'كان هيبقى', 'I would have gone.'),
      Vocab('could have', 'كان ممكن', 'I could have won.'),
      Vocab('might have', 'يمكن كان', 'It might have helped.'),
      Vocab('otherwise', 'وإلا', 'Leave now, otherwise you will be late.'),
      Vocab('as long as', 'طالما', 'As long as you try, it is fine.'),
      Vocab('provided that', 'بشرط', 'I will go provided that you come.'),
      Vocab('in case', 'لو حصل', 'Take an umbrella in case it rains.'),
      Vocab('outcome', 'نتيجة', 'The outcome was good.'),
    ],
    grammar: Grammar('Third and mixed conditionals', 'الثالث: If + past perfect، would have + III لحاجة مستحيلة في الماضي. المختلط: If I had studied (ماضي)، I would be a doctor now (حاضر).', ['If I had known, I would have helped.', 'If she had left earlier, she wouldn\'t have missed the train.', 'If I had studied medicine, I would be a doctor now.']),
    idioms: [
      Idiom('hindsight is 20/20', 'الندم متأخر', 'Hindsight is 20/20.'),
      Idiom('what if', 'ماذا لو', 'What if we had waited?'),
    ],
    reading: Reading('Last month Rami lost an important contract. "If I had checked the email, I would have seen the change," he says. His manager replies, "If you had asked, we would have helped you." Rami now works more carefully. "If I hadn\'t made that mistake, I wouldn\'t be so organised today," he says.', [
      Q(id: 'b2n02r1', type: 'mcq', promptAr: 'Why did Rami lose the contract?', choices: ['He did not check the email', 'He was late', 'He was ill'], answer: 'He did not check the email', why: 'النص.'),
      Q(id: 'b2n02r2', type: 'mcq', promptAr: 'What is the result today?', choices: ['He is more organised', 'He is angry', 'He changed job'], answer: 'He is more organised', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Lea', 'If you had told me, I would have come.'),
      DialogueLine('Sam', 'I didn\'t want to bother you.'),
      DialogueLine('Lea', 'You wouldn\'t have bothered me.'),
      DialogueLine('Sam', 'Next time I will ask.'),
    ], [
      Q(id: 'b2n02d1', type: 'mcq', promptAr: 'الصح للماضي المستحيل:', choices: ['If you had told me, I would have come.', 'If you told me, I would come.', 'If you had told me, I would come had.'], answer: 'If you had told me, I would have come.', why: 'had + III، would have + III.'),
    ]),
    writing: Writing('اكتب 3 جمل لو + ماضي.', 'If I had studied, I would have passed. If she had left earlier, she would have caught the train.'),
    quiz: [
      Q(id: 'b2n02q1', type: 'mcq', promptAr: 'If I had known, I ___ have helped.', choices: ['would', 'will', 'had'], answer: 'would', why: 'would have + III.'),
      Q(id: 'b2n02q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['would', 'studied', 'passed', 'If', 'have', 'I', 'I', 'had'], answer: 'If I had studied I would have passed', why: 'third conditional.'),
      Q(id: 'b2n02q3', type: 'type', promptAr: 'اكتب بالإنجليزي: وإلا', answer: 'otherwise', accept: ['otherwise'], why: 'وإلا = otherwise.'),
      Q(id: 'b2n02q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'provided', choices: ['provided', 'otherwise', 'outcome'], answer: 'provided', why: 'provided = بشرط.'),
      Q(id: 'b2n02q5', type: 'mcq', promptAr: 'If I ___ earlier, I would not be late now. (مختلط)', choices: ['had left', 'left', 'leave'], answer: 'had left', why: 'مختلط: past perfect + would now.'),
      Q(id: 'b2n02q6', type: 'mcq', promptAr: 'Take a coat ___ it gets cold.', choices: ['in case', 'unless', 'although'], answer: 'in case', why: 'in case = لو حصل.'),
    ],
    speak: ['If I had known, I would have helped.', 'I could have won.', 'Take an umbrella in case it rains.'],
  ),
  Unit(
    id: 'b2n03', level: 'B2', titleAr: 'هيكون خلص', titleEn: 'Future perfect and future continuous',
    vocab: [
      Vocab('by then', 'بحلول ذلك الوقت', 'By then, I will have finished.'),
      Vocab('by the end of', 'بنهاية', 'By the end of May, I will have left.'),
      Vocab('this time tomorrow', 'الوقت ده بكرة', 'This time tomorrow, I will be flying.'),
      Vocab('deadline', 'موعد نهائي', 'The deadline is Friday.'),
      Vocab('achieve', 'يحقق', 'I want to achieve my goals.'),
      Vocab('graduate', 'يتخرج', 'I will graduate in June.'),
      Vocab('career goal', 'هدف مهني', 'My career goal is to lead a team.'),
      Vocab('in ten years', 'بعد عشر سنين', 'In ten years, I will be a manager.'),
    ],
    grammar: Grammar('Future perfect and continuous', 'Future perfect: will have + III لحاجة هتكون خلصت قبل وقت معين. Future continuous: will be + ing لحاجة هتكون شغالة وقت معين.', ['By Friday, I will have finished the report.', 'This time tomorrow, I will be flying to Dubai.', 'In ten years, she will have become a doctor.']),
    idioms: [
      Idiom('in the pipeline', 'تحت التنفيذ', 'A new project is in the pipeline.'),
      Idiom('on the horizon', 'قريب', 'Change is on the horizon.'),
    ],
    reading: Reading('Basma has big plans. By next June she will have graduated. This time next year she will be working at a bank in Cairo. In ten years she will have saved enough money to open her own business. "It will not be easy," she says, "but I will have learnt a lot by then."', [
      Q(id: 'b2n03r1', type: 'mcq', promptAr: 'What will Basma have done by June?', choices: ['Graduated', 'Opened a business', 'Moved to Cairo'], answer: 'Graduated', why: 'النص.'),
      Q(id: 'b2n03r2', type: 'mcq', promptAr: 'What will she be doing next year?', choices: ['Working at a bank', 'Studying abroad', 'Travelling'], answer: 'Working at a bank', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Hany', 'Can we meet on Friday at three?'),
      DialogueLine('Basma', 'I will be travelling then.'),
      DialogueLine('Hany', 'Will you have finished the report by Thursday?'),
      DialogueLine('Basma', 'Yes, I will have sent it by Wednesday.'),
    ], [
      Q(id: 'b2n03d1', type: 'mcq', promptAr: 'هتكون شغالة سفر وقت معين:', choices: ['I will be travelling then.', 'I will have travelling then.', 'I will travel been then.'], answer: 'I will be travelling then.', why: 'will be + ing.'),
    ]),
    writing: Writing('اكتب خططك بعد 5 سنين.', 'By 2031, I will have finished university. I will be working as an engineer. I will have bought a flat.'),
    quiz: [
      Q(id: 'b2n03q1', type: 'mcq', promptAr: 'By Friday, I ___ finished the report.', choices: ['will have', 'will be', 'am'], answer: 'will have', why: 'future perfect.'),
      Q(id: 'b2n03q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['I', 'be', 'flying', 'time', 'This', 'tomorrow', 'will'], answer: 'This time tomorrow I will be flying', why: 'future continuous.'),
      Q(id: 'b2n03q3', type: 'type', promptAr: 'اكتب بالإنجليزي: يتخرج', answer: 'graduate', accept: ['graduate'], why: 'يتخرج = graduate.'),
      Q(id: 'b2n03q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'deadline', choices: ['deadline', 'achieve', 'graduate'], answer: 'deadline', why: 'deadline = موعد نهائي.'),
      Q(id: 'b2n03q5', type: 'mcq', promptAr: 'At 9 tomorrow, she ___ working.', choices: ['will be', 'will have', 'has been'], answer: 'will be', why: 'future continuous.'),
      Q(id: 'b2n03q6', type: 'mcq', promptAr: 'In ten years, I ___ saved a lot.', choices: ['will have', 'will be', 'am'], answer: 'will have', why: 'future perfect.'),
    ],
    speak: ['By Friday, I will have finished the report.', 'This time tomorrow, I will be flying.', 'In ten years, I will have saved a lot.'],
  ),
  Unit(
    id: 'b2n04', level: 'B2', titleAr: 'حكاية بتحكيها', titleEn: 'Narrative tenses',
    vocab: [
      Vocab('suddenly', 'فجأة', 'Suddenly, the door opened.'),
      Vocab('meanwhile', 'في الوقت ده', 'Meanwhile, I was waiting outside.'),
      Vocab('eventually', 'في الآخر', 'Eventually, we found the way.'),
      Vocab('at first', 'في الأول', 'At first, I was nervous.'),
      Vocab('turn out', 'يطلع', 'It turned out to be a mistake.'),
      Vocab('realise', 'يدرك', 'I realised I was lost.'),
      Vocab('luckily', 'لحسن الحظ', 'Luckily, a man helped us.'),
      Vocab('in the end', 'في النهاية', 'In the end, we laughed.'),
    ],
    grammar: Grammar('Narrative tenses', 'لما بنحكي: past simple للأحداث الأساسية، past continuous للخلفية، past perfect لحاجة حصلت قبلها. The sun was shining when I arrived. I had never seen such a view.', ['It was raining when we arrived.', 'I had never seen such a place.', 'Suddenly, the lights went out.']),
    idioms: [
      Idiom('once upon a time', 'كان يا ما كان', 'Once upon a time...'),
      Idiom('long story short', 'ملخص الحكاية', 'Long story short, we won.'),
    ],
    reading: Reading('It was raining heavily when we reached the village. We had been driving for six hours and we were exhausted. At first, we could not find the hotel. Meanwhile, the rain was getting worse. Eventually, a kind man showed us the way. In the end, it turned out to be the best trip of our lives.', [
      Q(id: 'b2n04r1', type: 'mcq', promptAr: 'What was the weather like when they arrived?', choices: ['Raining heavily', 'Sunny', 'Snowy'], answer: 'Raining heavily', why: 'النص.'),
      Q(id: 'b2n04r2', type: 'mcq', promptAr: 'How did they find the hotel?', choices: ['A man showed them', 'They used a map', 'They called the hotel'], answer: 'A man showed them', why: 'النص.'),
    ]),
    dialogue: Dialogue([
      DialogueLine('Nour', 'How was your trip?'),
      DialogueLine('Rami', 'It was amazing. We had been driving for hours when we got lost.'),
      DialogueLine('Nour', 'What happened?'),
      DialogueLine('Rami', 'Luckily, a man helped us. It turned out he knew the hotel owner.'),
    ], [
      Q(id: 'b2n04d1', type: 'mcq', promptAr: 'اختار الجملة الصح للحكي:', choices: ['We had been driving for hours when we got lost.', 'We have driven for hours when we got lost.', 'We drive for hours when we lost.'], answer: 'We had been driving for hours when we got lost.', why: 'past perfect continuous + past simple.'),
    ]),
    writing: Writing('اكتب حكاية قصيرة (3 جمل).', 'It was dark when I left. I had never walked there alone. Suddenly, I heard a noise.'),
    quiz: [
      Q(id: 'b2n04q1', type: 'mcq', promptAr: 'I ___ never seen such a view before.', choices: ['had', 'have', 'was'], answer: 'had', why: 'past perfect.'),
      Q(id: 'b2n04q2', type: 'order', promptAr: 'رتّب الكلمات لتكوّن جملة:', choices: ['was', 'arrived', 'we', 'raining', 'when', 'It'], answer: 'It was raining when we arrived', why: 'narrative.'),
      Q(id: 'b2n04q3', type: 'type', promptAr: 'اكتب بالإنجليزي: في الآخر (e...)', answer: 'eventually', accept: ['eventually'], why: 'eventually = في الآخر.'),
      Q(id: 'b2n04q4', type: 'listen', promptAr: 'اسمع واختار الكلمة اللي سمعتها:', say: 'meanwhile', choices: ['meanwhile', 'suddenly', 'luckily'], answer: 'meanwhile', why: 'meanwhile = في الوقت ده.'),
      Q(id: 'b2n04q5', type: 'mcq', promptAr: 'We ___ driving for hours when we got lost.', choices: ['had been', 'have been', 'are'], answer: 'had been', why: 'past perfect continuous.'),
      Q(id: 'b2n04q6', type: 'mcq', promptAr: '___, a man helped us. (لحسن الحظ)', choices: ['Luckily', 'Suddenly', 'Meanwhile'], answer: 'Luckily', why: 'luckily.'),
    ],
    speak: ['It was raining when we arrived.', 'Suddenly, the lights went out.', 'Luckily, a man helped us.'],
  ),
];
