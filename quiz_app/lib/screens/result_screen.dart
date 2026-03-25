import 'package:flutter/material.dart';
import '../models/question.dart';
import 'home_screen.dart';

// Écran de résultats affiché à la fin du quiz
class ResultScreen extends StatelessWidget {
  final List<Question> questions; // Liste des questions du quiz
  final List<dynamic> userAnswers; // Réponses données par l'utilisateur
  final int score; // Score obtenu

  ResultScreen({
    required this.questions,
    required this.userAnswers,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    // Calcul du pourcentage de bonnes réponses
    double pct = score / questions.length;

    return Scaffold(
      appBar: AppBar(title: Text('Résultats')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Affichage du score obtenu
            Text(
              'Score: $score/${questions.length}',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            // Message personnalisé selon le score
            Text(
              pct > 0.8
                  ? 'Bravo, Expert Java !'
                  : pct > 0.5
                      ? 'Bon travail !'
                      : 'Encore un effort…',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            // Liste des questions avec les réponses de l'utilisateur
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (ctx, i) {
                  final q = questions[i]; // Question actuelle
                  final u = userAnswers[i]; // Réponse utilisateur
                  final c = q.answer; // Réponse correcte

                  // Vérification si la réponse est correcte
                  final ok = q.type == 'reponse-directe'
                      ? u.toString().trim().toLowerCase() ==
                          c.toString().trim().toLowerCase()
                      : u == c;

                  // Carte colorée en vert si bonne réponse, rouge sinon
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    color: ok
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    child: ListTile(
                      leading: Icon(
                        ok ? Icons.check_circle : Icons.cancel,
                        color: ok ? Colors.green : Colors.red,
                      ),
                      title: Text(q.question), // Texte de la question
                      subtitle: q.type == 'reponse-directe'
                          // Réponse directe affichée textuellement
                          ? Text('Vous: $u  •  Correct: $c')
                          // QCM ou vrai/faux : options sélectionnées
                          : Text(
                              'Vous: ${u != null ? q.options[u] : '—'}  •  Correct: ${q.options[c]}'),
                    ),
                  );
                },
              ),
            ),
            // Bouton pour rejouer le quiz (retour à l'écran d'accueil)
            ElevatedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
                (r) => false,
              ),
              child: Text('Rejouer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                    EdgeInsets.symmetric(vertical: 14, horizontal: 32),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
