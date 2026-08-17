import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/results_screen.dart';

class AnswerSummary extends StatelessWidget {
  final QuestionSummary summaryItem;
  const AnswerSummary({super.key, required this.summaryItem});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Text(
            summaryItem.question,
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (!summaryItem.isCorrect)
            Text(
              summaryItem.givenAnswer,
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 202, 171, 252),
              ),
            ),
          Text(
            summaryItem.correctAnswer,
            style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 181, 254, 246),
            ),
          ),
        ],
      ),
    );
  }
}
