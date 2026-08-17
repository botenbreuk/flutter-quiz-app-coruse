import 'package:flutter/material.dart';
import 'package:quiz_app/questions_summary/answer_summary.dart';
import 'package:quiz_app/questions_summary/question_index.dart';
import 'package:quiz_app/results_screen.dart';

class QuestionsSummary extends StatelessWidget {
  final List<QuestionSummary> summary;

  const QuestionsSummary(this.summary, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: summary.map((sum) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                QuestionIndex(summaryItem: sum),
                AnswerSummary(summaryItem: sum),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
