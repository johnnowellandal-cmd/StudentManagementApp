import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/student.dart';

class ApiService {

  static const String baseUrl = "http://10.0.2.2/student_api";

  static Future<List<Student>> getStudents() async {
    final response = await http.get(Uri.parse("$baseUrl/get_students.php"));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);

      return data.map((e) =>
          Student(id: e['id'], name: e['name'], course: e['course'])
      ).toList();
    } else {
      throw Exception("Failed to load students");
    }
  }

  static Future<void> addStudent(Student student) async {
    await http.post(
      Uri.parse("$baseUrl/add_student.php"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "id": student.id,
        "name": student.name,
        "course": student.course
      }),
    );
  }

  static Future<void> updateStudent(Student student) async {
    await http.post(
      Uri.parse("$baseUrl/update_student.php"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "id": student.id,
        "name": student.name,
        "course": student.course
      }),
    );
  }

  static Future<void> deleteStudent(String id) async {
    await http.post(
      Uri.parse("$baseUrl/delete_student.php"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "id": id
      }),
    );
  }
}