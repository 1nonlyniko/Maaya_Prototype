import 'package:flutter/material.dart';
import 'package:maaya_todo/models/events.dart';
class EventsPage extends StatefulWidget {
  final List<Event> events;
  final void Function(Event) addEvent;
  final void Function(int, Event) editEvent;
  final void Function(int) deleteEvent;

  const EventsPage({
    super.key,
    required this.events,
    required this.addEvent,
    required this.editEvent,
    required this.deleteEvent,
  });

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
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
              TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Title")),
              TextField(controller: _dateController, decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(controller: _occasionController, decoration: const InputDecoration(labelText: "Occasion")),
              TextField(controller: _notesController, decoration: const InputDecoration(labelText: "Notes")),
              TextField(controller: _employeesController, decoration: const InputDecoration(labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final newEvent = Event(
                title: _titleController.text,
                date: _dateController.text,
                occasion: _occasionController.text,
                notes: _notesController.text,
                employees: _employeesController.text.split(",").map((e) => e.trim()).toList(),
              );
              widget.addEvent(newEvent);
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showEditEventDialog(int index, Event e) {
    final _titleController = TextEditingController(text: e.title);
    final _dateController = TextEditingController(text: e.date);
    final _occasionController = TextEditingController(text: e.occasion);
    final _notesController = TextEditingController(text: e.notes);
    final _employeesController = TextEditingController(text: e.employees.join(', '));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Event"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Title")),
              TextField(controller: _dateController, decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(controller: _occasionController, decoration: const InputDecoration(labelText: "Occasion")),
              TextField(controller: _notesController, decoration: const InputDecoration(labelText: "Notes")),
              TextField(controller: _employeesController, decoration: const InputDecoration(labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final updatedEvent = Event(
                title: _titleController.text,
                date: _dateController.text,
                occasion: _occasionController.text,
                notes: _notesController.text,
                employees: _employeesController.text.split(",").map((e) => e.trim()).toList(),
              );
              widget.editEvent(index, updatedEvent);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: widget.events.length,
        itemBuilder: (context, index) {
          final e = widget.events[index];
          return Card(
            child: ListTile(
              title: Text(e.title),
              subtitle: Text(
                  "Date: ${e.date}\nOccasion: ${e.occasion}\nNotes: ${e.notes}\nEmployees: ${e.employees.join(', ')}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _showEditEventDialog(index, e),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => widget.deleteEvent(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddEventDialog,
        backgroundColor: Colors.black87,
        child: const Icon(Icons.add),
      ),
    );
  }
}
