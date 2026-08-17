class QuizQuestion {
  final String question;
  final List<String> _answers;
  final String correctAnswer;

  QuizQuestion(this.question, this._answers, this.correctAnswer) {
    _answers.add(correctAnswer);
  }

  List<String> getAnswers() {
    _answers.shuffle();
    return _answers;
  }
}
