import 'package:quiz/models/question.dart';

class Quiz {
  final String id;
  final String title;
  final String description;
  final List<Question> questions;
  final String category;
  final int passingScore; // percentage needed to pass

  Quiz({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
    required this.category,
    this.passingScore = 60,
  });
}
