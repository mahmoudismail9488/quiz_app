import 'package:flutter/material.dart';

class SummaryDetails extends StatelessWidget {
  const SummaryDetails(this.summary, {super.key});
  final List<Map<String, Object>> summary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summary.map((data) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: data["user_answer"] == data["correct_answer"]
                      ? Colors.green
                      : Colors.red,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  
                  child:
                      Text((((data["question_index"] as int) + 1)).toString()),
                ),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data["question"] as String),
                    SizedBox(
                      height: 5,
                    ),
                    Text(data["user_answer"] as String,
                        style: TextStyle(color: Colors.red)),
                    Text(data["correct_answer"] as String,
                        style: TextStyle(color: Colors.greenAccent))
                  ],
                ))
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
