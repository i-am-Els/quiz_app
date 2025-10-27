import 'package:flutter/material.dart';
import 'package:quiz_app/gradient_container.dart';
import 'package:quiz_app/models/quiz_question.dart';
import 'package:quiz_app/questions.dart';
import 'package:quiz_app/result_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/data/questions.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'start-screen';
  final selectedAnswers = <String>[];

  static List<QuizQuestion> getQuestions(int numberOfQuestions) {
    // get 10 questions randomly from questions_list, keep questions_list unchanged
    var tenQuestions = List<QuizQuestion>.of(questionsList);
    tenQuestions.shuffle();
    return tenQuestions.take(numberOfQuestions).toList();
  }

  @override
  void initState() {
    // setState not needed since this runs before build runs.
    activeScreen = 'start-screen';
    super.initState();
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == externQuestions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  void switchScreen() {
    setState(() {
      externQuestions.clear();
      externQuestions.addAll( getQuestions(10) );
      activeScreen = 'questions-screen';
    });
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      selectedAnswers.clear();
      screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer);
    }

    if (activeScreen == 'result-screen') {
      screenWidget = ResultScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: Scaffold(body: GradientContainer(child: screenWidget)),
    );
  }
}
