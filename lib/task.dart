class Task {
  String title;
  DateTime date;
  bool isDone;

  Task({
    required this.title,
    required this.date,
    this.isDone = false
  });
}