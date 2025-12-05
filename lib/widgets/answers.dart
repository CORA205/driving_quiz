import 'package:flutter/material.dart';

class Answer extends StatelessWidget {
  final String answer;
  final VoidCallback onTap;
  final bool isSelected;

  const Answer({super.key, required this.answer, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          onTap();
        },
        borderRadius: BorderRadius.circular(10),
        splashColor: Colors.green,
        child: Container(
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isSelected ? Colors.green : Colors.white,
            border: Border.all(color: Colors.green),
          ),
          child: Text(answer,
                style: TextStyle(color: isSelected ? Colors.white : Colors.green, fontSize: 20,),
                textAlign: TextAlign.center,
          )

        )
    );
  }
}