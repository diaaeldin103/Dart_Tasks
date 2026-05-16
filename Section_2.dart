import 'dart:math';

void main() {
  var random = Random();
  int degree = random.nextInt(101);
  print("Degree : $degree");
  if (degree >= 95) {
    print("Grade is : +A");
  } else if (degree >= 90) {
    print("Grade is : -A");
  } else if (degree >= 85) {
    print("Grade is : +B");
  } else if (degree >= 80) {
    print("Grade is : -B");
  } else if (degree >= 75) {
    print("Grade is : +C");
  } else if (degree >= 70) {
    print("Grade is : -C");
  } else if (degree >= 65) {
    print("Grade is : +D");
  } else if (degree >= 60) {
    print("Grade is : -D");
  } else {
    print("Grade is : F");
  }
}
