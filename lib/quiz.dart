import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/start_screen.dart';

enum Screens { start, questions, results }

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  Screens activeScreen = Screens.start;
  List<String> givenAnswers = [];

  void onReturnHome() {
    setState(() {
      givenAnswers = [];
      activeScreen = Screens.start;
    });
  }

  void onRestart() {
    setState(() {
      givenAnswers = [];
      activeScreen = Screens.questions;
    });
  }

  void switchScreen() {
    setState(() {
      activeScreen = Screens.questions;
    });
  }

  void chooseAnswer(String answer) {
    givenAnswers.add(answer);

    if (givenAnswers.length == questions.length) {
      setState(() {
        activeScreen = Screens.results;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = switch (activeScreen) {
      Screens.start => StartScreen(onStart: switchScreen),
      Screens.questions => QuestionsScreen(onSelect: chooseAnswer),
      Screens.results => ResultsScreen(
        onReturnHome: onReturnHome,
        onRestart: onRestart,
        answers: givenAnswers,
      ),
    };

    return MaterialApp(
      scrollBehavior: const ScrollBehavior().copyWith(overscroll: false),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 132, 104, 180),
                Color.fromARGB(255, 52, 21, 106),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
