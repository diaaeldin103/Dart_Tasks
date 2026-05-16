// ================= Person Class =================
class Person {
  String name;
  int _age;

  Person(this.name, this._age);

  int get age => _age;

  set age(int value) {
    if (value > 0) {
      _age = value;
    } else {
      print("Invalid age!");
    }
  }

  static String universityName = "Sohag University";
}

class Employee extends Person {
  double salary;

  Employee(String name, int age, this.salary) : super(name, age);

  void showInfo() {
    print("Name: $name");
    print("Age: $age");
    print("Salary: $salary");
  }
}

abstract class Skills {
  void programming();
  void communication();
}

class Developer extends Employee implements Skills {
  // Constructor
  Developer(String name, int age, double salary) : super(name, age, salary);

  // Override programming
  @override
  void programming() {
    print("Programming skill: Dart developer");
  }

  @override
  void communication() {
    print("Communication skill: Good team communication");
  }
}

void main() {
  Developer dev = Developer("Ahmed", 25, 8000);

  print("University: ${Person.universityName}");

  dev.showInfo();

  dev.programming();
  dev.communication();
}
