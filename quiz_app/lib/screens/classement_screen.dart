import 'package:flutter/material.dart';
import '../models/score.dart'; // Modèle représentant un score
import '../services/api_service.dart'; // Service pour accéder à l'API backend
import 'home_screen.dart'; // Page d'accueil

// Écran affichant le classement des joueurs
class ClassementScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre d'application avec le titre "Classement"
      appBar: AppBar(title: Text('Classement')),

      // Corps de l'écran avec un FutureBuilder pour charger les scores depuis l'API
      body: FutureBuilder<List<Score>>(
        future: ApiService().fetchScores(), // Appel à l'API pour récupérer les scores
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            // Affichage d'un indicateur de chargement si l'appel est en attente
            return Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            // Affichage d'un message d'erreur si la requête échoue
            return Center(child: Text('Erreur : ${snap.error}'));
          }

          // Une fois les données chargées, affichage des scores
          final scores = snap.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView.builder(
              itemCount: scores.length, // Nombre d'éléments dans la liste
              itemBuilder: (ctx, i) {
                final s = scores[i]; // Récupération d’un score
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 6), // Marge entre les cartes
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)), // Coins arrondis
                  elevation: 2, // Effet d'ombre
                  child: ListTile(
                    // Affichage du rang du joueur
                    leading: Text(
                      '#${i + 1}', // Position dans le classement
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    title: Text(s.joueur), // Nom du joueur
                    trailing: Text('${s.score} pts'), // Score du joueur
                  ),
                );
              },
            ),
          );
        },
      ),

      // Bouton de retour à l'accueil en bas de l'écran
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => HomeScreen()), // Retour à HomeScreen
            (r) => false, // Supprime les autres écrans de la pile
          ),
          child: Text('Accueil'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30), // Style du bouton
            ),
            padding:
                EdgeInsets.symmetric(vertical: 14, horizontal: 32), // Taille du bouton
          ),
        ),
      ),
    );
  }
}
