import 'dart:convert';
import 'dart:math';

class Question {
  final String category;
  final String difficulty;
  final String question;
  final String correctAnswer;
  final List<String> incorrectAnswers;
  late final List<String> shuffledAnswers;

  Question({
    required this.category,
    required this.difficulty,
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
  }) {
    shuffledAnswers = [...incorrectAnswers, correctAnswer]..shuffle(Random());
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    String decode(String value) => utf8.decode(base64.decode(value));

    return Question(
      category: decode(json['category'] as String),
      difficulty: decode(json['difficulty'] as String),
      question: decode(json['question'] as String),
      correctAnswer: decode(json['correct_answer'] as String),
      incorrectAnswers: (json['incorrect_answers'] as List<dynamic>)
          .map((e) => decode(e as String))
          .toList(),
    );
  }

  factory Question.fromDecoded(Map<String, dynamic> decoded) {
    return Question(
      category: decoded['category'] as String,
      difficulty: decoded['difficulty'] as String,
      question: decoded['question'] as String,
      correctAnswer: decoded['correct_answer'] as String,
      incorrectAnswers: List<String>.from(decoded['incorrect_answers'] as List),
    );
  }
}
