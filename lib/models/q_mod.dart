class Question {
  final String question;
  final List<String> answers;
  final int correctAnswer;
  final String explication;

  Question({ required this.question, required this.answers, required this.correctAnswer, required this.explication});
  
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'] as String,
      answers: List<String>.from(json['answers']),
      correctAnswer: json['correctAnswer'] as int,
      explication: json['explication'] as String,
    );
  }
}