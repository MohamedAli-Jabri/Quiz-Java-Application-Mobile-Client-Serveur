const mongoose = require('mongoose');

const questionSchema = new mongoose.Schema({
  type: {
    type: String,
    enum: ['qcm', 'vrai-faux', 'reponse-directe'],
    required: true
  },
  question: {
    type: String,
    required: true
  },
  options: [String], 
  answer: mongoose.Schema.Types.Mixed // index, booléen ou string
});

module.exports = mongoose.model('Question', questionSchema);
