enum QuestionType { multipleChoice, trueFalse }

class Question {
  final String id;
  final String questionText;
  final QuestionType type;
  final List<String> options;
  final String correctAnswer;
  final String? explanation;

  Question({
    required this.id,
    required this.questionText,
    required this.type,
    required this.options,
    required this.correctAnswer,
    this.explanation,
  });
}
