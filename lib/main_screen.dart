import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen(this.updateFunction,{super.key});

  final void Function() updateFunction;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        children: [
          Image(width: 200, image: AssetImage("assets/images/quiz-logo.png"),color:const Color.fromARGB(150, 255, 255, 255)),
          Text(
              style: TextStyle(
                  fontSize: 26,
                  color: const Color.fromARGB(255, 255, 255, 255)),
              "Learn Flutter the fun way!"),
          OutlinedButton.icon(
              onPressed:updateFunction,
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white,backgroundColor: Colors.black),
              icon:Icon(Icons.arrow_right_alt,color: Colors.white,size:26),
              label: Text("Start Quiz!"))
        ],
      ),
    );
  }
}
