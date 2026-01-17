import 'package:flutter/material.dart';
import 'package:student_records_app/screens/student_form.dart';
import '../model/student.dart';
import '../screen/student_list.dart';
import 'dart:math';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final List<Student> _students = [];

  void _addStudent(Student student) {
    setState(() {
      _students.add(student);
    });
  }

  void _deleteStudent(String id) {
    setState(() {
      _students.removeWhere((student) => student.id == id);
    });
  }

  void _editStudent(Student updatedStudent) {
    final index =
        _students.indexWhere((student) => student.id == updatedStudent.id);

    setState(() {
      _students[index] = updatedStudent;
    });
  }

  @override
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
                          if (result != null) _editStudent(result);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteStudent(student.id),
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
          if (result != null) _addStudent(result);
        },
      ),
    );
  }
}
