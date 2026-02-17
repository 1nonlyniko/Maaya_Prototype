import 'package:flutter/material.dart';
import 'package:maaya_todo/Utils/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Maaya Studio"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        children: [
          TodoTile(
            taskName: 'tits this app',
            taskCompleted: false, 
            onChanged: (p0) {},
          ),
        ],
      ),
    );
  }
}