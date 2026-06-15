void main()
{
  int score = 85;

  List<String> gradeList = ["A", "B", "C", "D", "F"];

  print("Good");

  for(String grade in gradeList)
  {
    print("Grade: $grade $score");
  }

}