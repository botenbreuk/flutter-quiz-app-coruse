import 'package:flutter/material.dart';
import 'package:quiz_app/results_screen.dart';

class QuestionIndex extends StatelessWidget {
  final QuestionSummary summaryItem;

  const QuestionIndex({super.key, required this.summaryItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: summaryItem.isCorrect
            ? const Color.fromARGB(255, 150, 198, 241)
            : const Color.fromARGB(255, 249, 133, 241),
        shape: BoxShape.circle,
      ),
      child: Text("${summaryItem.index + 1}"),
    );
  }
}
