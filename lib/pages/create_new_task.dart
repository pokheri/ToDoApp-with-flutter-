import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todoapp/api/task.dart';
import 'package:todoapp/controller.dart';
import 'package:todoapp/controller.dart';

final now = DateTime.now();

class CreateNewTask extends StatefulWidget {
  final Map<String, dynamic>? task;
  final String mode;
  const CreateNewTask({super.key, this.task, this.mode = 'create'});

  @override
  State<CreateNewTask> createState() => _CreateNewTaskState();
}

class _CreateNewTaskState extends State<CreateNewTask> {
  @override
  void initState() {
    super.initState();
    if (widget.task == null) {
    } else {
      var task = widget.task!;
      titleController.text = task['title'];
      bodyController.text = task['description'];
    }
  }

  @override
  void dispose() {
    super.dispose();
    titleController.text = '';
    bodyController.text = '';
  }

  @override
  Widget build(BuildContext context) {
    String currentDate = DateFormat('d MMMM h:mm a').format(now);
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              int returnValue;
              if (widget.mode == 'update') {
                returnValue = await updateTask(widget.task!['id']);
              }
              returnValue = await postTask(
                titleController.text,
                bodyController.text,
              );
              if (returnValue == 1) {
                Navigator.pop(context);
              }
            },
            icon: Icon(Icons.check, size: 40),
          ),
        ],
        actionsPadding: EdgeInsets.only(right: 30),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: Icon(Icons.arrow_back, size: 30),
        ),
      ),

      floatingActionButton: widget.mode == 'update'
          ? FloatingActionButton(
              onPressed: () async {
                int value = await deleteTask(widget.task!['id']);
                if (value == 1) {
                  Navigator.pop(context);
                }
              },
              backgroundColor: Colors.red[400],
              splashColor: Colors.amber[50],
              child: Icon(Icons.delete, color: Colors.white),
            )
          : null,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 14, right: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                maxLines: null,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Title",
                  hintStyle: TextStyle(fontSize: 20, color: Colors.black38),
                ),
                style: TextStyle(color: Colors.black, fontSize: 22),
              ),
              Text(
                widget.task?['updated_at'] ?? currentDate,
                style: TextStyle(color: Colors.black38),
              ),
              SizedBox(height: 40),
              TextField(
                controller: bodyController,
                decoration: InputDecoration(
                  hintText: "Start typing ",
                  hintStyle: TextStyle(color: Colors.black38, fontSize: 20),
                  border: InputBorder.none,
                ),
                style: TextStyle(color: Colors.black, fontSize: 18),
                maxLines: 100,
                autocorrect: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
