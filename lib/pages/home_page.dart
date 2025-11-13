import 'package:flutter/material.dart';
import 'package:todoapp/pages/create_new_task.dart';
import 'package:todoapp/widgets/list_todo.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Task's "), centerTitle: true),
      body: ListToDoWidget(),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return CreateNewTask();
              },
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
