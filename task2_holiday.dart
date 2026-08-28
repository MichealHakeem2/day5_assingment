class Holiday {
  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  bool inSameMonth(Holiday other) {
    return month == other.month;
  }

  static double avgDate(List<Holiday> holidays) {
    int sum = 0;
    for (var h in holidays) {
      sum += h.day;
    }
    return sum / holidays.length;
  }
}

void main() {
  Holiday h1 = Holiday("Independence Day", 4, "July");
  Holiday h2 = Holiday("Eid", 10, "July");
  Holiday h3 = Holiday("Christmas", 25, "December");

  print("h1 and h2 in same month: ${h1.inSameMonth(h2)}");
  print("h1 and h3 in same month: ${h1.inSameMonth(h3)}");

  List<Holiday> list = [h1, h2, h3];
  print("Average date: ${Holiday.avgDate(list)}");
}
