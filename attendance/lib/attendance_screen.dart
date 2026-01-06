import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AttendanceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Attendance')),
      body: FutureBuilder(
        future: http.get(
          Uri.parse(
            'https://yourdomain.com/api/get_attendance.php',
          ), // <-- Replace with your URL
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading data'));
          }

          List students = jsonDecode(snapshot.data!.body);

          if (students.isEmpty) {
            return Center(child: Text('No students found'));
          }

          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return ListTile(
                title: Text(student['name']),
                subtitle: Text(
                  'ID: ${student['id']} - Status: ${student['status']}',
                ),
                trailing: student['status'] == 'Present'
                    ? Icon(Icons.check_circle, color: Colors.green)
                    : Icon(Icons.cancel, color: Colors.red),
              );
            },
          );
        },
      ),
    );
  }
}
