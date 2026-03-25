# 🎯 Quiz Java — Application Mobile Client-Serveur

Application mobile de quiz pour tester vos connaissances en **Java**, basée sur une architecture client-serveur.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)](https://flutter.dev)
[![Node.js](https://img.shields.io/badge/Node.js-Express%205-green?logo=node.js)](https://nodejs.org)
[![MongoDB](https://img.shields.io/badge/Database-MongoDB%20Atlas-brightgreen?logo=mongodb)](https://www.mongodb.com/atlas)

---

## 📺 Démo vidéo

👉 [Voir la démo sur YouTube](https://youtu.be/_VYqhrGe8AM)

---

## 🏗️ Architecture

```
┌─────────────────────────┐        REST API       ┌─────────────────────────┐
│   Flutter Mobile App    │ ◄────────────────────► │   Node.js + Express     │
│       (quiz_app)        │     HTTP / JSON        │     (quiz-backend)      │
└─────────────────────────┘                        └─────────────────────────┘
                                                              │
                                                              │ Mongoose ODM
                                                              ▼
                                                   ┌─────────────────────────┐
                                                   │     MongoDB Atlas        │
                                                   └─────────────────────────┘
```

---

## ✨ Fonctionnalités

- 📝 **3 types de questions** : QCM, Vrai/Faux, Réponse directe
- ⏱️ **Timer par question** (30 secondes avec indicateur visuel)
- 📊 **Score automatique** calculé en temps réel
- 🔍 **Correction détaillée** après le quiz
- 🏆 **Classement persistant** des joueurs (MongoDB)

---

## 🛠️ Technologies utilisées

| Couche | Technologies |
|---|---|
| Frontend mobile | Flutter, Dart, `http`, `percent_indicator` |
| Backend | Node.js, Express.js 5, Mongoose |
| Base de données | MongoDB Atlas (cloud) |

---

## 🚀 Installation et lancement

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (≥ 2.18)
- [Node.js](https://nodejs.org) (≥ 18)
- Un cluster [MongoDB Atlas](https://www.mongodb.com/atlas) (gratuit)

---

### 1. Backend (Node.js)

```bash
# Accéder au dossier backend
cd quiz-backend

# Installer les dépendances
npm install

# Copier le fichier d'exemple et configurer vos variables
cp .env.example .env
# Editer .env avec votre MONGO_URI réel

# Lancer le serveur
node server.js
# Ou en mode développement (rechargement automatique) :
npm run dev
```

Le serveur démarre sur `http://localhost:3000`.

---

### 2. Frontend (Flutter)

> ⚠️ **Important** : Avant de lancer l'app, ouvrir `quiz_app/lib/services/api_service.dart`
> et remplacer `localhost` par l'IP de votre machine sur le réseau local :
>
> ```dart
> // Exemple :
> final String baseUrl = 'http://192.168.1.42:3000/api';
> ```

```bash
# Accéder au dossier Flutter
cd quiz_app

# Installer les dépendances
flutter pub get

# Lancer l'application (émulateur ou appareil connecté)
flutter run
```

---

## 📡 API Endpoints

| Méthode | Route | Description |
|---|---|---|
| `GET` | `/api/questions` | Récupère toutes les questions |
| `POST` | `/api/score` | Enregistre le score d'un joueur |
| `GET` | `/api/scores` | Retourne le classement (trié par score) |

---

## 📁 Structure du projet

```
├── quiz-backend/           # Serveur Node.js
│   ├── config/db.js        # Connexion MongoDB
│   ├── models/             # Schémas Mongoose
│   │   ├── Question.js
│   │   └── Score.js
│   ├── routes/
│   │   └── quizRoutes.js   # Routes REST
│   ├── server.js           # Point d'entrée
│   ├── .env.example        # Template de configuration
│   └── package.json
│
└── quiz_app/               # Application Flutter
    └── lib/
        ├── main.dart
        ├── models/         # Classes Question & Score
        ├── services/       # Appels API (api_service.dart)
        └── screens/        # UI (Home, Quiz, Result, Classement)
```

---

## ⚙️ Configuration

Copier `quiz-backend/.env.example` vers `quiz-backend/.env` et renseigner :

```env
MONGO_URI=mongodb+srv://<user>:<password>@<cluster>.mongodb.net/quizdb?...
PORT=3000
```

> 🔒 **Ne jamais committer le fichier `.env`** — il est dans le `.gitignore`.

---

## 👥 Auteurs

Projet réalisé en binôme dans le cadre d'un mini-projet académique.
