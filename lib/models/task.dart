class StudyTask {
  StudyTask({
    required this.title,
    required this.subject,
    required this.time,
    required this.date,
    this.done = false,
    this.planner = false,
  });
  String title, subject, time;
  DateTime date;
  bool done, planner;
}
