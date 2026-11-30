// Data models for Nour's English app.
class Vocab {
  final String w, ar, ex;
  const Vocab(this.w, this.ar, this.ex);
}

class Idiom {
  final String en, ar, ex;
  const Idiom(this.en, this.ar, this.ex);
}

class Grammar {
  final String title, ar;
  final List<String> examples;
  const Grammar(this.title, this.ar, this.examples);
}

/// One exercise question.
/// type: 'mcq' | 'order' | 'type' | 'listen'
/// - mcq/listen: choices shown, [answer] is the correct choice text.
/// - order: choices are the shuffled words, [answer] is the full correct sentence.
/// - type: free text, [answer] plus [accept] are accepted (normalized).
class Q {
  final String id;
  final String type;
  final String promptAr;
  final String say;
  final List<String> choices;
  final String answer;
  final List<String> accept;
  final String why;
  const Q({
    required this.id,
    required this.type,
    this.promptAr = '',
    this.say = '',
    this.choices = const [],
    this.answer = '',
    this.accept = const [],
    this.why = '',
  });
}

class Reading {
  final String text;
  final List<Q> qs;
  const Reading(this.text, this.qs);
}

class DialogueLine {
  final String who, en;
  const DialogueLine(this.who, this.en);
}

class Dialogue {
  final List<DialogueLine> lines;
  final List<Q> turns;
  const Dialogue(this.lines, this.turns);
}

class Writing {
  final String promptAr, modelEn;
  const Writing(this.promptAr, this.modelEn);
}

class Unit {
  final String id, level, titleAr, titleEn;
  final List<Vocab> vocab;
  final Grammar grammar;
  final List<Idiom> idioms;
  final Reading reading;
  final Dialogue dialogue;
  final Writing writing;
  final List<Q> quiz;
  final List<String> speak;
  const Unit({
    required this.id,
    required this.level,
    required this.titleAr,
    required this.titleEn,
    required this.vocab,
    required this.grammar,
    required this.idioms,
    required this.reading,
    required this.dialogue,
    required this.writing,
    required this.quiz,
    required this.speak,
  });
}
