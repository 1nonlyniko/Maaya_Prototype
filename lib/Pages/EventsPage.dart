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
    final titleController = TextEditingController();
    final dateController = TextEditingController();
    final occasionController = TextEditingController();
    final notesController = TextEditingController();
    final employeesController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Event"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
              TextField(controller: dateController, decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(controller: occasionController, decoration: const InputDecoration(labelText: "Occasion")),
              TextField(controller: notesController, decoration: const InputDecoration(labelText: "Notes")),
              TextField(controller: employeesController, decoration: const InputDecoration(labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final newEvent = Event(
                title: titleController.text,
                date: dateController.text,
                occasion: occasionController.text,
                notes: notesController.text,
                employees: employeesController.text.split(",").map((e) => e.trim()).toList(),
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
    final titleController = TextEditingController(text: e.title);
    final dateController = TextEditingController(text: e.date);
    final occasionController = TextEditingController(text: e.occasion);
    final notesController = TextEditingController(text: e.notes);
    final employeesController = TextEditingController(text: e.employees.join(', '));

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Event"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
              TextField(controller: dateController, decoration: const InputDecoration(labelText: "Date YYYY-MM-DD")),
              TextField(controller: occasionController, decoration: const InputDecoration(labelText: "Occasion")),
              TextField(controller: notesController, decoration: const InputDecoration(labelText: "Notes")),
              TextField(controller: employeesController, decoration: const InputDecoration(labelText: "Employees (comma separated)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final updatedEvent = Event(
                title: titleController.text,
                date: dateController.text,
                occasion: occasionController.text,
                notes: notesController.text,
                employees: employeesController.text.split(",").map((e) => e.trim()).toList(),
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
