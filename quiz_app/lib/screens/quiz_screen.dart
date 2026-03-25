// Importation des packages nécessaires
import 'dart:async'; // Pour le timer
import 'package:flutter/material.dart'; // Widgets Flutter
import 'package:percent_indicator/percent_indicator.dart'; // Pour les barres de progression

// Importation des modèles et services
import '../models/question.dart';
import '../models/score.dart';
import '../services/api_service.dart';
import 'result_screen.dart'; // Écran final des résultats

// Déclaration de l'écran du quiz avec le nom du joueur en paramètre
class QuizScreen extends StatefulWidget {
  final String joueur;
  QuizScreen({required this.joueur});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Question> questions = []; // Liste des questions
  List<dynamic> userAnswers = []; // Réponses de l'utilisateur
  int currentIndex = 0; // Index de la question actuelle
  int score = 0; // Score de l'utilisateur
  bool loading = true; // Indique si les données sont en cours de chargement

  // Timer
  static const int maxSec = 30; // Durée maximale par question
  late int remSec; // Temps restant
  Timer? timer; // Objet Timer

  final TextEditingController _textCtrl = TextEditingController(); // Pour les réponses écrites

  @override
  void initState() {
    super.initState();
    _loadQuestions(); // Charger les questions au démarrage
  }

  @override
  void dispose() {
    timer?.cancel(); // Arrêter le timer quand on quitte l'écran
    _textCtrl.dispose(); // Nettoyer le contrôleur texte
    super.dispose();
  }

  // Fonction pour charger les questions depuis l'API
  Future<void> _loadQuestions() async {
    questions = await ApiService().fetchQuestions(); // Appel de l'API
    userAnswers = List.filled(questions.length, null); // Initialiser les réponses à null
    setState(() {
      loading = false;
      _startTimer(); // Démarrer le timer après chargement
    });
  }

  // Fonction pour démarrer le timer
  void _startTimer() {
    remSec = maxSec;
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() => remSec--);
      if (remSec <= 0) _submitAnswer(null); // Si temps écoulé, passer à la question suivante
    });
  }

  // Soumettre une réponse
  void _submitAnswer(dynamic ans) {
    userAnswers[currentIndex] = ans;
    if (ans != null && _isCorrect(ans)) score++; // Incrémenter le score si la réponse est correcte
    _nextQuestion();
  }

  // Vérifie si la réponse est correcte
  bool _isCorrect(dynamic ans) {
    final correct = questions[currentIndex].answer;
    if (questions[currentIndex].type == 'reponse-directe') {
      // Comparaison pour les réponses écrites (insensible à la casse et aux espaces)
      return ans.toString().trim().toLowerCase() ==
          correct.toString().trim().toLowerCase();
    }
    return ans == correct; // Pour les QCM et vrai/faux
  }

  // Passer à la question suivante
  void _nextQuestion() {
    timer?.cancel(); // Arrêter le timer actuel
    _textCtrl.clear(); // Vider le champ de réponse
    if (currentIndex < questions.length - 1) {
      setState(() => currentIndex++); // Aller à la prochaine question
      _startTimer(); // Redémarrer le timer
    } else {
      // Si c'est la dernière question, soumettre le score à l’API
      ApiService()
          .submitScore(Score(joueur: widget.joueur, score: score))
          .then((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              questions: questions,
              userAnswers: userAnswers,
              score: score,
            ),
          ),
        );
      });
    }
  }

  // Construction de l'interface utilisateur
  @override
  Widget build(BuildContext context) {
    if (loading) {
      // Afficher un spinner pendant le chargement
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final q = questions[currentIndex]; // Question actuelle

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${currentIndex + 1}/${questions.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Barre de progression horizontale du quiz
            LinearPercentIndicator(
              lineHeight: 8,
              percent: (currentIndex + 1) / questions.length,
              progressColor: Colors.blue,
              backgroundColor: Colors.grey.shade300,
            ),
            SizedBox(height: 16),

            // Timer circulaire
            CircularPercentIndicator(
              radius: 60,
              lineWidth: 8,
              percent: remSec / maxSec,
              center: Text('$remSec s'),
              progressColor: remSec > 5 ? Colors.green : Colors.red,
            ),
            SizedBox(height: 24),

            // Texte de la question
            Text(
              q.question,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 24),

            // Affichage des options pour QCM ou vrai/faux
            if (q.type == 'qcm' || q.type == 'vrai-faux')
              ...q.options.map((opt) {
                int idx = q.options.indexOf(opt);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: ElevatedButton(
                    onPressed: () => _submitAnswer(idx),
                    child: Text(opt),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(
                          vertical: 14, horizontal: 32),
                    ),
                  ),
                );
              }).toList(),

            // Affichage du champ pour la réponse écrite
            if (q.type == 'reponse-directe') ...[
              TextField(
                controller: _textCtrl,
                decoration: InputDecoration(
                  hintText: 'Votre réponse',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => _submitAnswer(_textCtrl.text),
                child: Text('Valider'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                      EdgeInsets.symmetric(vertical: 14, horizontal: 32),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
