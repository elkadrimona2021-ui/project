import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class AddStudentScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Student')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Student Name'),
            ),
            TextField(
              controller: idController,
              decoration: InputDecoration(labelText: 'Student ID'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
  var url = Uri.parse('https://attendace2026.atwebpages.com/api/add_student.php');
  var response = await http.post(url, body: {
    'id': idController.text,
    'name': nameController.text,
  });
  var data = jsonDecode(response.body);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(data['message'])),
  );
  if(data['status'] == 'success'){
    idController.clear();
    nameController.clear();
  }
},

              child: Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
