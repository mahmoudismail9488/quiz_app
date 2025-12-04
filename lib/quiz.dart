import 'package:flutter/material.dart';
import 'package:quiz_flutter_app/main_screen.dart';
import 'package:quiz_flutter_app/quiz_screen.dart';
import 'package:quiz_flutter_app/data/questions.dart';
import 'package:quiz_flutter_app/results_screen.dart';
class Quiz extends StatefulWidget{
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  final List<String> selectedAnswers = [];
  var activeScreen = "start";
  void switchScreen(){
    setState(() {
      activeScreen = "questions";
    });
  }
  void addAnswer(String answer){
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length){
      setState(() {
        activeScreen = "Result";
      });
    }
  }
  void restart(){
    setState(() {
      selectedAnswers.clear();
      activeScreen = "start";
    });
  }
  @override
  Widget build(BuildContext context) {
    Widget currentScreen =  MainScreen(switchScreen);
    if(activeScreen == "questions"){
      currentScreen = QuizScreen(onSelect: addAnswer);
    }
    if(activeScreen == "Result"){
      currentScreen = ResultsScreen(restart: restart,chosenAnswers: selectedAnswers,);
    }
    return MaterialApp(
    home: Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.bottomRight,
                colors: [const Color.fromARGB(255, 31, 163, 180), const Color.fromARGB(255, 21, 54, 112)])),
        child: currentScreen,
      ),
    ),
  );
  }
}