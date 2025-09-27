import 'package:flutter/material.dart';
import '../models/question.dart';
import '../models/quiz.dart';
import '../models/quiz_result.dart';

class QuizProvider extends ChangeNotifier {
  Quiz? _currentQuiz;
  int _currentQuestionIndex = 0;
  List<UserAnswer> _userAnswers = [];
  String? _selectedAnswer;

  Quiz? get currentQuiz => _currentQuiz;
  int get currentQuestionIndex => _currentQuestionIndex;
  List<UserAnswer> get userAnswers => _userAnswers;
  String? get selectedAnswer => _selectedAnswer;

  Question? get currentQuestion {
    if (_currentQuiz == null ||
        _currentQuestionIndex >= _currentQuiz!.questions.length) {
      return null;
    }
    return _currentQuiz!.questions[_currentQuestionIndex];
  }

  bool get isLastQuestion =>
      _currentQuestionIndex == (_currentQuiz?.questions.length ?? 0) - 1;
  double get progress =>
      (_currentQuestionIndex + 1) / (_currentQuiz?.questions.length ?? 1);

  void startQuiz(Quiz quiz) {
    _currentQuiz = quiz;
    _currentQuestionIndex = 0;
    _userAnswers = [];
    _selectedAnswer = null;
    notifyListeners();
  }

  void selectAnswer(String answer) {
    _selectedAnswer = answer;
    notifyListeners();
  }

  void nextQuestion() {
    if (_selectedAnswer != null && currentQuestion != null) {
      _userAnswers.add(UserAnswer(
        questionId: currentQuestion!.id,
        selectedAnswer: _selectedAnswer!,
        correctAnswer: currentQuestion!.correctAnswer,
        isCorrect: _selectedAnswer == currentQuestion!.correctAnswer,
      ));

      _currentQuestionIndex++;
      _selectedAnswer = null;
      notifyListeners();
    }
  }

  QuizResult? completeQuiz() {
    if (_currentQuiz == null) return null;

    final correctAnswers =
        _userAnswers.where((answer) => answer.isCorrect).length;

    return QuizResult(
      quizId: _currentQuiz!.id,
      score: correctAnswers,
      totalQuestions: _currentQuiz!.questions.length,
      completedAt: DateTime.now(),
      userAnswers: _userAnswers,
    );
  }

  void resetQuiz() {
    _currentQuiz = null;
    _currentQuestionIndex = 0;
    _userAnswers = [];
    _selectedAnswer = null;
    notifyListeners();
  }
}
