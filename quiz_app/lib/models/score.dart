// Modèle Score : représente le score d’un joueur
class Score {
  final String joueur;
  final int score;

  Score({required this.joueur, required this.score});

  // Convertit un objet Score en JSON (pour l’envoyer à l’API)
  Map<String, dynamic> toJson() => {
        'joueur': joueur,
        'score': score,
      };

  // Création d’un Score à partir d’un JSON (reçu de l’API)
  factory Score.fromJson(Map<String, dynamic> json) {
    return Score(
      joueur: json['joueur'],
      score: json['score'],
    );
  }
}
