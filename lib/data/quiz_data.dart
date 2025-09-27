import '../models/question.dart';
import '../models/quiz.dart';

class QuizData {
  static final List<Quiz> quizzes = [
    Quiz(
      id: 'science_basic',
      title: 'Basic Science',
      description: 'Test your knowledge of basic scientific concepts',
      category: 'Science',
      passingScore: 70,
      questions: [
        Question(
          id: 'q1',
          questionText: 'What is the chemical symbol for water?',
          type: QuestionType.multipleChoice,
          options: ['H2O', 'CO2', 'O2', 'H2SO4'],
          correctAnswer: 'H2O',
          explanation: 'Water consists of 2 hydrogen atoms and 1 oxygen atom.',
        ),
        Question(
          id: 'q2',
          questionText: 'The Earth revolves around the Sun.',
          type: QuestionType.trueFalse,
          options: ['True', 'False'],
          correctAnswer: 'True',
          explanation: 'The Earth orbits the Sun in approximately 365.25 days.',
        ),
        Question(
          id: 'q3',
          questionText: 'What is the largest planet in our solar system?',
          type: QuestionType.multipleChoice,
          options: ['Earth', 'Jupiter', 'Saturn', 'Mars'],
          correctAnswer: 'Jupiter',
          explanation: 'Jupiter is the largest planet in our solar system.',
        ),
        Question(
          id: 'q4',
          questionText: 'Light travels faster than sound.',
          type: QuestionType.trueFalse,
          options: ['True', 'False'],
          correctAnswer: 'True',
          explanation:
              'Light travels at approximately 299,792,458 meters per second, much faster than sound.',
        ),
        Question(
          id: 'q5',
          questionText: 'How many bones are there in an adult human body?',
          type: QuestionType.multipleChoice,
          options: ['206', '195', '220', '185'],
          correctAnswer: '206',
          explanation: 'An adult human has 206 bones in their body.',
        ),
      ],
    ),
    Quiz(
      id: 'math_basic',
      title: 'Basic Mathematics',
      description: 'Test your basic math skills',
      category: 'Mathematics',
      passingScore: 60,
      questions: [
        Question(
          id: 'm1',
          questionText: 'What is 15 + 27?',
          type: QuestionType.multipleChoice,
          options: ['40', '42', '45', '38'],
          correctAnswer: '42',
        ),
        Question(
          id: 'm2',
          questionText: 'Is 17 a prime number?',
          type: QuestionType.trueFalse,
          options: ['True', 'False'],
          correctAnswer: 'True',
        ),
        Question(
          id: 'm3',
          questionText: 'What is 8 × 9?',
          type: QuestionType.multipleChoice,
          options: ['71', '72', '73', '74'],
          correctAnswer: '72',
        ),
      ],
    ),
  ];
}
