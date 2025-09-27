class QuizResult {
  final String quizId;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;
  final List<UserAnswer> userAnswers;

  QuizResult({
    required this.quizId,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
    required this.userAnswers,
  });

  double get percentage => (score / totalQuestions) * 100;
  bool isPassed(int passingScore) => percentage >= passingScore;
}

class UserAnswer {
  final String questionId;
  final String selectedAnswer;
  final String correctAnswer;
  final bool isCorrect;

  UserAnswer({
    required this.questionId,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });
}
