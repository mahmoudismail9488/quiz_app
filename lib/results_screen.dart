import 'package:flutter/material.dart';
import 'package:quiz_flutter_app/data/questions.dart';
import 'package:quiz_flutter_app/summary_details.dart';
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({required this.restart,super.key,required this.chosenAnswers});
  final void Function() restart;
  final List<String> chosenAnswers;

  List<Map<String,Object>> getSummary(){
    final List<Map<String,Object>>  summary = [];

    for(var i = 0; i < chosenAnswers.length; i++){
      summary.add({
        "question_index": i,
        "question": questions[i].text,
        "correct_answer": questions[i].answers[0],
        "user_answer": chosenAnswers[i]  
      });

    }
    return summary;
  }

  
  @override
  Widget build(BuildContext context) {
    final summaryData = getSummary();
    final numAllQuestions = questions.length;
    final numCorrectAnswers = summaryData.where((data){
      return data["user_answer"] == data["correct_answer"];
    }).length;
    return SizedBox(
        width: double.infinity,
        child: Container(
            margin: EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("You Have Answered $numCorrectAnswers out of $numAllQuestions"),
                SizedBox(height: 30),
                SummaryDetails(getSummary()),
                SizedBox(height: 30),
                TextButton.icon(onPressed:(){restart();}
                , label: Text("Restart Quiz",style: TextStyle(color: Colors.white),))
              ],
            )));
  }
}
