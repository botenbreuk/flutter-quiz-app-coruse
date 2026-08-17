import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  final String label;
  final VoidCallback onClick;

  const AnswerButton({super.key, required this.label, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
        backgroundColor: const Color.fromARGB(255, 39, 17, 75),
        foregroundColor: Colors.white,
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
      ),
    );
  }
}
