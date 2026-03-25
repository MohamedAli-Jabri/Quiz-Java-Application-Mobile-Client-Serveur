import 'package:flutter/material.dart';
import 'quiz_screen.dart'; // Écran du quiz
import 'classement_screen.dart'; // Écran du classement

// Écran d'accueil principal
class HomeScreen extends StatelessWidget {
  // Contrôleur pour récupérer le nom saisi par l'utilisateur
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Corps principal centré
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0), // Espacement horizontal
          child: Column(
            mainAxisSize: MainAxisSize.min, // Pour centrer verticalement le contenu
            children: [
              // Icône du quiz
              Icon(Icons.quiz, size: 80, color: Colors.blue),
              SizedBox(height: 16), // Espacement
              
              // Titre du quiz
              Text(
                'Quiz Java',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 32),

              // Champ de texte pour entrer le nom du joueur
              TextField(
                controller: _nameController, // Lien avec le contrôleur
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person), // Icône utilisateur
                  hintText: 'Votre nom', // Texte d’aide
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30), // Coins arrondis
                  ),
                ),
              ),
              SizedBox(height: 24),

              // Bouton pour démarrer le quiz
              ElevatedButton(
                onPressed: () {
                  // Vérifie que le champ n’est pas vide
                  if (_nameController.text.isNotEmpty) {
                    // Passe à l’écran du quiz en envoyant le nom
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            QuizScreen(joueur: _nameController.text),
                      ),
                    );
                  }
                },
                child: Text('Commencer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Couleur de fond
                  foregroundColor: Colors.white, // Couleur du texte
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                      EdgeInsets.symmetric(vertical: 14, horizontal: 32), // Taille du bouton
                ),
              ),
              SizedBox(height: 16),

              // Bouton pour accéder à l'écran de classement
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ClassementScreen()),
                ),
                child: Text('Classement'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade300, // Couleur claire
                  foregroundColor: Colors.black87,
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
      ),
    );
  }
}
