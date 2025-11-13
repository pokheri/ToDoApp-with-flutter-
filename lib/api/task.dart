import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

import 'dart:convert';

import 'package:todoapp/controller.dart';

Future<List<dynamic>> getTask() async {
  var url = Uri.parse(
    'https://companion-plate-entertainment-optional.trycloudflare.com/create-todo/',
  );
  var response = await http.get(url);

  if (response.statusCode == 200) {
    debugPrint('we got the data ');
    var value = jsonDecode(response.body);

    return value;
  } else {
    return [];
  }
}

Future<int> postTask(String title, String body) async {
  var url = Uri.parse(
    'https://companion-plate-entertainment-optional.trycloudflare.com/create-todo/',
  );
  var response = await http.post(
    url,
    body: {'title': title, 'description': body},
  );

  if (response.statusCode == 201) {
    debugPrint('we got the data ');
    var value = jsonDecode(response.body);
    return 1;
  } else {
    debugPrint('we got some error ');
    return 0;
  }
}

Future<int> updateTask(int id) async {
  print('we are calling  the update method for $id');
  var url = Uri.parse(
    'https://companion-plate-entertainment-optional.trycloudflare.com/update-task/$id/',
  );
  var response = await http.put(
    url,
    body: {'title': titleController.text, 'description': bodyController.text},
  );
  if (response.statusCode == 200) {
    return 1;
  }
  return 0;
}

Future<int> deleteTask(int id) async {
  print('we are calling  the update method for $id');
  var url = Uri.parse(
    'https://companion-plate-entertainment-optional.trycloudflare.com/delete-task/$id/',
  );
  var response = await http.delete(url);
  if (response.statusCode == 204) {
    return 1;
  }
  return 0;
}
