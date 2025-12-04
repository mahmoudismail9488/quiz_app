class QuizQuestion{
  const QuizQuestion(this.text,this.answers);

  final String text;
  final List<String> answers;
  List<String> shuffleList(){
    final mainList = List.of(answers);
    mainList.shuffle();
    return mainList;
  }
}