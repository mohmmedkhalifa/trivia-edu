class QuizSession {
  final DateTime date;
  final String category;
  final int score;
  final int totalQuestions;
  final int xpEarned;

  const QuizSession({
    required this.date,
    required this.category,
    required this.score,
    required this.totalQuestions,
    required this.xpEarned,
  });

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'category': category,
    'score': score,
    'totalQuestions': totalQuestions,
    'xpEarned': xpEarned,
  };

  factory QuizSession.fromJson(Map<String, dynamic> json) => QuizSession(
    date: DateTime.parse(json['date'] as String),
    category: json['category'] as String,
    score: json['score'] as int,
    totalQuestions: json['totalQuestions'] as int,
    xpEarned: json['xpEarned'] as int,
  );
}
