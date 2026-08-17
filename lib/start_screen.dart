import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  final VoidCallback onStart;

  const StartScreen({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 70,
        children: [
          Image.asset(
            "assets/images/quiz-logo.png",
            height: 300,
            opacity: const AlwaysStoppedAnimation(0.5),
          ),
          Text(
            "Learn Flutter the fun way!",
            style: GoogleFonts.lato(color: Colors.white, fontSize: 24),
          ),
          OutlinedButton.icon(
            onPressed: onStart,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.deepPurple,
              shadowColor: Colors.white,
              side: const BorderSide(color: Color.fromARGB(255, 139, 97, 213)),
            ),
            icon: const Icon(Icons.arrow_forward_outlined),
            label: const Text("Start quiz"),
          ),
        ],
      ),
    );
  }
}
