import 'package:flutter/material.dart';
import 'package:maaya_todo/models/events.dart';
import 'package:table_calendar/table_calendar.dart';

class DashboardPage extends StatefulWidget {
  final List<Event> events;

  const DashboardPage({super.key, required this.events});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  CalendarFormat _format = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  List<Event> get _eventsForSelectedDay {
    if (_selectedDay == null) return [];
    final dayString =
        "${_selectedDay!.year.toString().padLeft(4, '0')}-${_selectedDay!.month.toString().padLeft(2, '0')}-${_selectedDay!.day.toString().padLeft(2, '0')}";
    return widget.events.where((e) => e.date == dayString).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Dashboard",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Calendar
            TableCalendar(
              firstDay: DateTime.utc(2023, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _format,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onFormatChanged: (format) => setState(() => _format = format),
              calendarStyle: const CalendarStyle(
                todayDecoration:
                    BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
                selectedDecoration:
                    BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
              ),
            ),
            const SizedBox(height: 16),

            // Events of selected day
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Events on selected day",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            if (_eventsForSelectedDay.isEmpty)
              const Text("No events for this day.")
            else
              ..._eventsForSelectedDay.asMap().entries.map((entry) {
                int index = entry.key;
                Event e = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Occasion: ${e.occasion}"),
                        Text("Notes: ${e.notes}"),
                        Text("Employees: ${e.employees.join(', ')}"),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showEditEventDialog(index, e),
                    ),
                  ),
                );
              }).toList(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEventDialog(),
        backgroundColor: Colors.black87,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddEventDialog() {
    final _titleController = TextEditingController();
    final _dateController = TextEditingController();
    final _occasionController = TextEditingController();
    final _notesController = TextEditingController();
    final _employeesController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Event"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: "Title")),
              TextField(
                  controller: _dateController,
                  decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(
                  controller: _occasionController,
                  decoration: const InputDecoration(labelText: "Occasion")),
              TextField(
                  controller: _notesController,
                  decoration: const InputDecoration(labelText: "Notes")),
              TextField(
                  controller: _employeesController,
                  decoration: const InputDecoration(
                      labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                widget.events.add(Event(
                  title: _titleController.text,
                  date: _dateController.text,
                  occasion: _occasionController.text,
                  notes: _notesController.text,
                  employees: _employeesController.text
                      .split(",")
                      .map((e) => e.trim())
                      .toList(),
                ));
              });
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showEditEventDialog(int index, Event event) {
    final _titleController = TextEditingController(text: event.title);
    final _dateController = TextEditingController(text: event.date);
    final _occasionController = TextEditingController(text: event.occasion);
    final _notesController = TextEditingController(text: event.notes);
    final _employeesController =
        TextEditingController(text: event.employees.join(', '));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Event"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: "Title")),
              TextField(
                  controller: _dateController,
                  decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(
                  controller: _occasionController,
                  decoration: const InputDecoration(labelText: "Occasion")),
              TextField(
                  controller: _notesController,
                  decoration: const InputDecoration(labelText: "Notes")),
              TextField(
                  controller: _employeesController,
                  decoration: const InputDecoration(
                      labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                widget.events[index] = Event(
                  title: _titleController.text,
                  date: _dateController.text,
                  occasion: _occasionController.text,
                  notes: _notesController.text,
                  employees: _employeesController.text
                      .split(",")
                      .map((e) => e.trim())
                      .toList(),
                );
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}
