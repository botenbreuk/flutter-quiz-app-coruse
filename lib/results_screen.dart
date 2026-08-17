import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_summary/questions_summary.dart';

typedef QuestionSummary = ({
  int index,
  String question,
  String correctAnswer,
  String givenAnswer,
  bool isCorrect,
});

class ResultsScreen extends StatelessWidget {
  final VoidCallback onReturnHome;
  final VoidCallback onRestart;
  final List<String> answers;

  const ResultsScreen({
    super.key,
    required this.onReturnHome,
    required this.onRestart,
    required this.answers,
  });

  List<QuestionSummary> getSummaryData() {
    return [
      for (int i = 0; i < questions.length; i++)
        (
          index: i,
          question: questions[i].question,
          correctAnswer: questions[i].correctAnswer,
          givenAnswer: answers[i],
          isCorrect: questions[i].correctAnswer == answers[i],
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final List<QuestionSummary> summary = getSummaryData();
    final int totalQuestions = questions.length;
    final int totalCorrect = summary.where((s) => s.isCorrect).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 30,
          children: [
            Text(
              "You answered $totalCorrect out of $totalQuestions questions correctly",
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 230, 200, 253),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            QuestionsSummary(summary),
            Column(
              children: [
                OutlinedButton.icon(
                  onPressed: onRestart,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.deepPurple,
                    shadowColor: Colors.white,
                    side: const BorderSide(
                      color: Color.fromARGB(255, 139, 97, 213),
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text("Restart quiz"),
                ),
                OutlinedButton.icon(
                  onPressed: onReturnHome,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    shadowColor: Colors.deepPurple,
                  ),
                  icon: const Icon(Icons.home),
                  label: const Text("Home"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
