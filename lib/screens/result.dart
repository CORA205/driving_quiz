import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_game/screens/questions_screen.dart';
import 'package:quiz_game/screens/main_screen.dart';

class ResultPage extends StatefulWidget {
  final int score;
  const ResultPage({super.key, required this.score});
  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Final Results"),
          centerTitle: true,
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: Colors.black,
        ),
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.score < 10) ...[
                    Text("Vous devez encore travailler. N’abandonnez pas !", style: GoogleFonts.roboto(fontSize: 40, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20),
                    Icon(Icons.sentiment_very_dissatisfied, color: Colors.red, size: 100),
                    SizedBox(height: 20),
                  ],

                  if (widget.score >= 10 && widget.score < 14) ...[
                    Text("Bon effort ! Continuez à vous améliorer", style: GoogleFonts.roboto(fontSize: 40, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20),
                    Icon(Icons.sentiment_neutral, color: Colors.orange, size: 100),
                  ],
                  if (widget.score >= 14) ...[
                    Text("Félicitations ! Vous avez réussi le quiz", style: GoogleFonts.roboto(fontSize: 40, fontWeight: FontWeight.bold),),
                    SizedBox(height: 20),
                    Icon(Icons.sentiment_very_satisfied, color: Colors.green, size: 100),
                  ],
                  SizedBox(height: 20),
                  Text("Votre score : ${widget.score}/20, bonne chance !", style: GoogleFonts.satisfy(fontSize: 40, fontWeight: FontWeight.bold),),
                  SizedBox(height: 20),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => Quiz()));
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shadowColor: Colors.black,
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )
                          ),
                          child: Text("Reprendre la partie", style: GoogleFonts.roboto(fontWeight: FontWeight.w300)),
                        ),
                        SizedBox(width: 20),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => Menu()));
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shadowColor: Colors.black,
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )
                          ),
                          child: Text("Quitter la partie", style: GoogleFonts.roboto(fontWeight: FontWeight.w300)),
                        )
                      ]
                  )
                ]

            )
        )
    );
  }
}