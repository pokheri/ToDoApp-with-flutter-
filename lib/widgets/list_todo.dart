import 'package:flutter/material.dart';
import 'package:todoapp/api/task.dart';
import 'package:todoapp/utils/textstring.dart';
import 'package:todoapp/pages/create_new_task.dart';

class ListToDoWidget extends StatelessWidget {
  const ListToDoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getTask(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("we got some error please check that "));
        }
        final tasks = snapshot.data!;
        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            var task = tasks.elementAt(index);
            return SizedBox(
              child: Card(
                color: const Color.fromARGB(255, 234, 238, 243),
                margin: EdgeInsets.only(
                  top: 10,
                  bottom: 8,
                  left: 17,
                  right: 17,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CreateNewTask(task: task, mode: 'update');
                        },
                      ),
                    );
                  },
                  onLongPress: () {
                    print('the long presed is done man ');
                  },

                  splashColor: Colors.white,

                  child: Padding(
                    padding: const EdgeInsets.all(17),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          limitText(task['title']),
                          style: TextStyle(fontSize: 17),
                        ),
                        Text(
                          limitText(task['description']),
                          style: TextStyle(color: Colors.black54),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 7),
                          child: Text(task['updated_at']),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
