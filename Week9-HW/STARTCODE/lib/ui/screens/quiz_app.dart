import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentQuestionIndex = 0;
  int currentScreen = 0;
  
  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = 1;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    Question currentQuestion = widget.quizService.quiz.questions[currentQuestionIndex];
      widget.quizService.setPlayerAnswer(currentQuestion.id, answer,);

    setState(() {
      if (currentQuestionIndex < widget.quizService.quiz.questions.length - 1){
        currentQuestionIndex++;
      }
      else {
        currentScreen = 2;
      }
    });
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen

    setState(() {
      currentQuestionIndex = 0;
      currentScreen = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen; //variable can store a Flutter widget

    if (currentScreen == 0){
      screen = WelcomeScreen(
        title: widget.quizService.quiz.title, 
        onStartPresssed: onStartPressed);
    } else if (currentScreen == 1){
      screen = QuestionScreen(
        question: widget.quizService.quiz.questions[currentQuestionIndex],
        onAnswerSelected: onAnswerSelected);
    } else {
      screen = ResultScreen(
        score: widget.quizService.score,
        totalQuestions: widget.quizService.quiz.questions.length,
        onReStartPressed: onReStartPressed,
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: screen,
        ),
      ),
    );
  }
}
