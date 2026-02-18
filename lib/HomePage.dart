import 'package:flutter/material.dart';
import 'package:maaya_todo/Pages/DashboardPage.dart';
import 'package:maaya_todo/Pages/EventsPage.dart';
import 'package:maaya_todo/Pages/ProfilePage.dart';
import 'package:maaya_todo/models/events.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Tasks list
  List<Map<String, String>> tasks = [
  ];

  // Events list
  List<Event> events = [
    Event(
      title: "basta shoot ah",
      date: "2026-02-22",
      occasion: "Kasal",
      notes: "Bold ni peter",
      employees: ["Von", "Jayryl"],
    ),
  ];

  // ----- TASK FUNCTIONS -----
  void addTask(String title, String deadline, String priority) {
    setState(() {
      tasks.add({"title": title, "deadline": deadline, "priority": priority});
    });
  }

  void editTask(int index, String title, String deadline, String priority) {
    setState(() {
      tasks[index] = {"title": title, "deadline": deadline, "priority": priority};
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  // ----- EVENT FUNCTIONS -----
  void addEvent(Event event) {
    setState(() {
      events.add(event);
    });
  }

  void editEvent(int index, Event event) {
    setState(() {
      events[index] = event;
    });
  }

  void deleteEvent(int index) {
    setState(() {
      events.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DashboardPage(events: events), 
      EventsPage(
        events: events,
        addEvent: addEvent,
        editEvent: editEvent,
        deleteEvent: deleteEvent,
      ),
      ProfilePage(
        tasks: tasks,
        events: events,
        addTask: addTask,
        editTask: editTask,
        deleteTask: deleteTask,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Maaya Studio",
          style: TextStyle(
            fontFamily: "Galafera",
            fontSize: 28,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Events"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
