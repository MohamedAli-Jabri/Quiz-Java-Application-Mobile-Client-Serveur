const express = require('express');
const router = express.Router();
const Question = require('../models/Question');
const Score = require('../models/Score');

// GET toutes les questions
router.get('/questions', async (req, res) => {
  try {
    const questions = await Question.find();
    res.json(questions);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// POST score joueur
router.post('/score', async (req, res) => {
  const { joueur, score } = req.body;
  try {
    const newScore = new Score({ joueur, score });
    await newScore.save();
    res.status(201).json({ message: 'Score enregistré !' });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET classement des scores
router.get('/scores', async (req, res) => {
  try {
    const scores = await Score.find().sort({ score: -1, date: 1 });
    res.json(scores);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});



module.exports = router;
