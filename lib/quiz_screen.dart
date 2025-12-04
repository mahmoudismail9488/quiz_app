import 'package:flutter/material.dart';
import 'package:quiz_flutter_app/answer_button.dart';
import 'package:quiz_flutter_app/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key,required this.onSelect});
  final void Function(String answer) onSelect;
  
  @override
  State<QuizScreen> createState() {
    return _QuizScreenState();
  }
}

class _QuizScreenState extends State<QuizScreen> {
  var currentQuestion = 0;
  
  void nextQuestion(String answer) {
    widget.onSelect(answer);
    setState(() {
      currentQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final myQuestions = questions[currentQuestion];
    final answers = myQuestions.shuffleList().map((item) {
      return AnswerButton(item,(){nextQuestion(item);});
    });
    return SizedBox(
        width: double.infinity,
        child: Container(
            margin: EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                Text(
                  myQuestions.text,
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),
                ...answers
              ],
            )));
  }
}
