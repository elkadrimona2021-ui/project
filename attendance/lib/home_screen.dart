import 'package:flutter/material.dart';
import 'add_student_screen.dart';
import 'delete_student_screen.dart';
import 'attendance_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => AddStudentScreen()));
              },
              child: Text('Add Student'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => DeleteStudentScreen()));
              },
              child: Text('Delete Student'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => AttendanceScreen()));
              },
              child: Text('View Attendance'),
            ),
          ],
        ),
      ),
    );
  }
}
