import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/screens/result.dart';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import '../widgets/answers.dart';
import '../models/q_mod.dart';
import '../data/json_loader.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<Question> questions = [];
  int n = 1;
  bool loading = true;
  int? selectedAnswer;
  int points = 0;
  final CountDownController timerController = CountDownController();


  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    questions = await loadQuestions();
    setState(() {
      loading = false;
    });
  }

  void checkAnswer(){
    if (selectedAnswer == questions[n-1].correctAnswer) {
      points++;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
        appBar: AppBar(
          title: Text("Quiz"),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: Colors.black,
        ),
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Question $n/${questions.length}", style: GoogleFonts.jaldi(fontSize: 20, fontWeight: FontWeight.bold), ),
                  SizedBox(
                    height: 20,
                  ),
                  CircularCountDownTimer(
                    duration: 30,
                    controller: timerController,
                    width: 80,
                    height: 80,
                    fillColor: Colors.green,
                    ringColor: Colors.grey.shade300,
                    strokeWidth: 10,
                    strokeCap: StrokeCap.round,
                    textStyle: const TextStyle(
                        fontSize: 25,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                    textFormat: CountdownTextFormat.S,
                    autoStart: true,
                    isReverse: true,
                    onComplete: () {
                      setState(() {
                        checkAnswer();
                        selectedAnswer = null;
                        n++;

                        if (n > questions.length) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ResultPage(score: points)));
                        }
                      });

                      timerController.restart(duration: 30);
                    },
                  ),

                  SizedBox(
                    height: 20,
                  ),
                  Text(questions[n-1].question, style: GoogleFonts.federo(fontSize: 20, fontWeight: FontWeight.bold),),
                  SizedBox(
                    height: 20,
                  ),
                  Column(
                      children: [
                        for (int i = 0; i < questions[n-1].answers.length; i++)
                          Answer(
                              answer: questions[n-1].answers[i],
                              isSelected: selectedAnswer == i,
                              onTap: () {
                                setState(() {
                                  selectedAnswer = i;
                                });
                              },
                          ),
                      ],
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  ElevatedButton(
                    onPressed: (){
                      if (selectedAnswer != null){
                        checkAnswer();
                      }
                      if (n == questions.length){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ResultPage(score: points)));
                      }
                      setState(() {
                        n++;
                        selectedAnswer = null;
                        timerController.restart(duration: 30);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.green,
                      elevation: 8,
                      shadowColor: Colors.black,
                      //side: BorderSide(color: Colors.green, width: 2),
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                    child: Text("Suivant", style: GoogleFonts.gothicA1(fontWeight: FontWeight.w300)),
                  )
                ]
            )
        )
    );
  }
}