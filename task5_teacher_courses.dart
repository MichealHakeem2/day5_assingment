class Teacher {
  String name;
  List<String> courses = [];

  Teacher(this.name);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }
    courses.add(course);
    return true;
  }

  bool removeCourse(String course) {
    if (courses.contains(course)) {
      courses.remove(course);
      return true;
    }
    return false;
  }
}

void main() {
  Teacher t = Teacher("Mr. Ahmed");

  print("Add Math: ${t.addCourse("Math")}");
  print("Add Physics: ${t.addCourse("Physics")}");
  print("Add Math again: ${t.addCourse("Math")}");
  print("Remove Math: ${t.removeCourse("Math")}");
  print("Remove English: ${t.removeCourse("English")}");
}
