import 'package:flutter/material.dart';
import 'package:student_records_app/screens/student_form.dart';
import '../model/student.dart';
import '../services/api_service.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final List<Student> _students = [];
  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  void _loadStudents() async {
    final students = await ApiService.getStudents();

    setState(() {
      _students.clear();
      _students.addAll(students);
    });

  void addStudent(Student student) async {
  await ApiService.addStudent(student);
  _loadStudents();
}

  void deleteStudent(String id) async {
  await ApiService.deleteStudent(id);
  _loadStudents();
}

 void editStudent(Student student) async {
  await ApiService.updateStudent(student);
  _loadStudents();
}

  @override
  // ignore: unused_element
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Records')),
      body: _students.isEmpty
          ? const Center(child: Text('No students added yet'))
          : ListView.builder(
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return ListTile(
                  title: Text(student.name),
                  subtitle: Text(student.course),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StudentFormScreen(
                                student: student,
                              ),
                            ),
                          );
                          if (result != null) editStudent(result);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => deleteStudent(student.id),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const StudentFormScreen(),
            ),
          );
          if (result != null) addStudent(result);
        },
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }}
