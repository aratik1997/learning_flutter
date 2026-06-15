void main() 
{
  String studentName = "Atikur Rahman";
  int marks = 65;

  String? grade;
  // 2. Using If case statement to determine the grade based on marks
  if (marks >= 80) 
  {
    grade = "A";
  } else if (marks >= 70) {
    grade = "B";
  } else if (marks >= 60) {
    grade = "C";
  } else {
    grade = "F";
  }

  String? description;
  // 3. Using Switch case statement to provide a description based on the grade
  switch (grade) 
  {
    case "A":
      description = "Excellent";
      break;
    case "B":
      description = "Good Job";
      break;
    case "C":
      description = "Good";
      break;
    default:
      description = "More Effort";
  }

  print("Student Report");
  print("");
  print("Name: $studentName");
  print("Marks: $marks");
  print("Grade: $grade");
  print("");
  print(description);
}