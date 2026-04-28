import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final List<Map<String, String>> tasks;
  final List events; 
  final Function(String, String, String) addTask;
  final Function(int, String, String, String) editTask;
  final Function(int) deleteTask;

  const ProfilePage({super.key, 
    required this.tasks,
    required this.events,
    required this.addTask,
    required this.editTask,
    required this.deleteTask,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.black87,
            child: Icon(Icons.person, size: 50, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            "Niko",
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          const Text("Tasks", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                child: ListTile(
                  title: Text(task["title"]!),
                  subtitle: Text("Deadline: ${task["deadline"]} | Priority: ${task["priority"]}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _showEditTaskDialog(context, index, task),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => deleteTask(index),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          ElevatedButton(
              onPressed: () => _showAddTaskDialog(context),
              child: const Text("Add Task")),
        ],
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    final deadlineController = TextEditingController();
    String priority = "High";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: deadlineController, decoration: const InputDecoration(labelText: "Deadline YYYY-MM-DD")),
            DropdownButton<String>(
              value: priority,
              items: const [
                DropdownMenuItem(value: "High", child: Text("High")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "Low", child: Text("Low")),
              ],
              onChanged: (value) {
                priority = value!;
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () {
                addTask(titleController.text, deadlineController.text, priority);
                Navigator.pop(context);
              },
              child: const Text("Add")),
        ],
      ),
    );
  }

  void _showEditTaskDialog(BuildContext context, int index, Map<String, String> task) {
    final titleController = TextEditingController(text: task["title"]);
    final deadlineController = TextEditingController(text: task["deadline"]);
    String priority = task["priority"]!;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: deadlineController, decoration: const InputDecoration(labelText: "Deadline YYYY-MM-DD")),
            DropdownButton<String>(
              value: priority,
              items: const [
                DropdownMenuItem(value: "High", child: Text("High")),
                DropdownMenuItem(value: "Medium", child: Text("Medium")),
                DropdownMenuItem(value: "Low", child: Text("Low")),
              ],
              onChanged: (value) {
                priority = value!;
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
              onPressed: () {
                editTask(index, titleController.text, deadlineController.text, priority);
                Navigator.pop(context);
              },
              child: const Text("Save")),
        ],
      ),
    );
  }
}
