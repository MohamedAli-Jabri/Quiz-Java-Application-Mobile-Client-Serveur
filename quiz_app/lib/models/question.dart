// Modèle Question : représente une question dans le quiz
class Question {
  final String type; // 'qcm', 'vrai-faux', ou 'reponse-directe'
  final String question; // Le texte de la question
  final List<String> options; // Liste d'options pour QCM ou vrai/faux
  final dynamic answer; // La bonne réponse (peut être String ou int)

  Question({
    required this.type,
    required this.question,
    required this.options,
    required this.answer,
  });

  // Factory pour créer un objet Question à partir du JSON
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      type: json['type'],
      question: json['question'],
      options: List<String>.from(json['options'] ?? []),
      answer: json['answer'],
    );
  }
}
