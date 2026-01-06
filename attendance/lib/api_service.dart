import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://yourdomain.com/api"; // replace with your AwardSpace URL

  static Future<List> getStudents() async {
    final response = await http.get(Uri.parse('$baseUrl/get_students.php'));
    return json.decode(response.body);
  }

  static Future<bool> addStudent(String name) async {
    final response = await http.post(
      Uri.parse('$baseUrl/add_student.php'),
      body: {'name': name},
    );
    return json.decode(response.body)['success'];
  }

  static Future<bool> addAttendance(int studentId, String date, String status) async {
    final response = await http.post(
      Uri.parse('$baseUrl/add_attendance.php'),
      body: {'student_id': studentId.toString(), 'date': date, 'status': status},
    );
    return json.decode(response.body)['success'];
  }

  static Future<List> getAttendance(int studentId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/get_attendance.php?student_id=$studentId'),
    );
    return json.decode(response.body);
  }
}
