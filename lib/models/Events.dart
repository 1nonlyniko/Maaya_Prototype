// models/Event.dart
class Event {
  String title;
  String date;
  String occasion;
  String notes;
  List<String> employees;

  Event({
    required this.title,
    required this.date,
    required this.occasion,
    required this.notes,
    required this.employees,
  });
}
