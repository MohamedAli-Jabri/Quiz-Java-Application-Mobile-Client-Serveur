// Service d'appel à l’API backend (questions, scores)
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';
import '../models/score.dart';

class ApiService {
  final String baseUrl = 'http://localhost:3000/api'; // URL de base de l'API

  // Récupération des questions
  Future<List<Question>> fetchQuestions() async {
    final res = await http.get(Uri.parse('$baseUrl/questions'));
    if (res.statusCode == 200) {
      return (json.decode(res.body) as List)
          .map((m) => Question.fromJson(m))
          .toList();
    }
    throw Exception('Erreur chargement questions');
  }

  // Envoi du score d’un joueur
  Future<void> submitScore(Score score) async {
    final res = await http.post(
      Uri.parse('$baseUrl/score'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(score.toJson()),
    );
    if (res.statusCode != 201) {
      throw Exception('Erreur enregistrement score');
    }
  }

  // Récupération du classement
  Future<List<Score>> fetchScores() async {
    final res = await http.get(Uri.parse('$baseUrl/scores'));
    if (res.statusCode == 200) {
      return (json.decode(res.body) as List)
          .map((m) => Score.fromJson(m))
          .toList();
    }
    throw Exception('Erreur récupération classement');
  }
}
