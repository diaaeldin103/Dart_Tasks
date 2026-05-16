import 'dart:io';

void main() {
  List<String> names = [];
  List<List<double>> grades = [];

  //  عدد الطلبة
  int studentCount = readInt("Enter number of students: ");

  // إدخال بيانات كل طالب
  for (int i = 0; i < studentCount; i++) {
    print("\nStudent ${i + 1}:");

    stdout.write("Enter name: ");
    String name = stdin.readLineSync()!.trim();

    int subjectCount = readInt("Enter number of subjects: ");

    List<double> studentGrades = [];

    for (int j = 0; j < subjectCount; j++) {
      double grade = readDouble("Enter grade for subject ${j + 1}: ");
      studentGrades.add(grade);
    }

    names.add(name);
    grades.add(studentGrades);
  }

  //  قائمة الأختيارات
  while (true) {
    print("\n----------Menu------------");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");

    int choice = readInt("Enter your choice: ");

    switch (choice) {
      case 1:
        showAll(names, grades);
        break;

      case 2:
        searchStudent(names, grades);
        break;

      case 3:
        print("Exiting...");
        return;

      default:
        print("Invalid choice!");
    }
  }
}

//Functions of the program

// عرض كل النتائج
void showAll(List<String> names, List<List<double>> grades) {
  for (int i = 0; i < names.length; i++) {
    double avg = average(grades[i]);
    String letter = getGrade(avg);

    print("\nName: ${names[i].toUpperCase()}");
    print("Average: ${avg.toStringAsFixed(2)}");
    print("Grade: $letter");
  }
}

// البحث عن طالب
void searchStudent(List<String> names, List<List<double>> grades) {
  stdout.write("Enter student name: ");
  String search = stdin.readLineSync()!.trim().toLowerCase();

  int index = names.indexWhere((name) => name.toLowerCase() == search);

  if (index == -1) {
    print("Student not found!");
  } else {
    double avg = average(grades[index]);
    print("Average: ${avg.round()}");
  }
}

// حساب المتوسط
double average(List<double> list) {
  double sum = list.reduce((a, b) => a + b);
  return sum / list.length;
}

// تحديد التقدير
String getGrade(double avg) {
  if (avg >= 90)
    return "A";
  else if (avg >= 80)
    return "B";
  else if (avg >= 70)
    return "C";
  else
    return "F";
}

// قراءة رقم صحيح مع التحقق
int readInt(String message) {
  while (true) {
    stdout.write(message);
    try {
      return int.parse(stdin.readLineSync()!);
    } catch (e) {
      print("Invalid input! Please enter a valid integer.");
    }
  }
}

// قراءة رقم عشري مع التحقق
double readDouble(String message) {
  while (true) {
    stdout.write(message);
    try {
      return double.parse(stdin.readLineSync()!);
    } catch (e) {
      print("Invalid input! Please enter a valid number.");
    }
  }
}
