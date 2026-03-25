// Point d’entrée principal de l’application
import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Page d’accueil du quiz

void main() {
  runApp(MyApp()); // Lancement de l'application
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App', // Titre affiché dans le multitâche
      debugShowCheckedModeBanner: false, // Retirer la bannière "debug"
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, // Thème de couleur principal
      ),
      home: HomeScreen(), // Page d’accueil comme point de départ
    );
  }
}
