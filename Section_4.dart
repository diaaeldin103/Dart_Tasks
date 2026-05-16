// ---------------------- Part 1---------------------

// 1. Set  أسماء الطلبة
Set<String> students = {};

// 2. إضافة طالب
void addStudent(String name) {
  students.add(name);
}

// 3. طباعة Recursive
void printStudentsRecursive(List<String> list, [int index = 0]) {
  if (index >= list.length) return;

  print(list[index]);
  printStudentsRecursive(list, index + 1);
}

// Part 2

// 1. Map لتخزين الطلبة ودرجاتهم
Map<String, List<double>> studentCourses = {};

// 2. إضافة كورس (مع درجة اختيارية)
void addCourse(String student, String course, [double grade = 0]) {
  studentCourses.putIfAbsent(student, () => []);
  studentCourses[student]!.add(grade);
}

// 5. حساب المتوسط باستخدام higher-order + lambda
double averageGrade(String student) {
  var grades = studentCourses[student];

  if (grades == null || grades.isEmpty) return 0;

  double sum = grades.reduce((a, b) => a + b); // lambda
  return sum / grades.length;
}

void main() {
  // -------- Part 1 --------
  addStudent("Ali");
  addStudent("Mona");
  addStudent("Ali");

  print("Using forEach (lambda):");
  students.forEach((s) => print(s)); // lambda

  print("\nUsing recursion:");
  printStudentsRecursive(students.toList());

  // Spread operator
  Set<String> newStudents = {"Sara", "Omar"};
  students = {...students, ...newStudents};

  print("\nAfter merge:");
  students.forEach((s) => print(s));

  // Part 2
  addCourse("Ali", "Math", 90);
  addCourse("Ali", "Science", 80);
  addCourse("Mona", "Math", 70);

  print("\nAverages:");
  studentCourses.forEach((student, _) {
    double avg = averageGrade(student);
    print("$student: $avg");
  });
}
