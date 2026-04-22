import 'package:flutter/material.dart';
import 'student_model.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  final List<Map<String, dynamic>> staticData = const [
    {'name': 'Aryan', 'attendance': 1},
    {'name': 'Riya', 'attendance': 0},
    {'name': 'Aadit', 'attendance': 1},
    {'name': 'Siddhi', 'attendance': 0},
    {'name': 'Ananya', 'attendance': 1},
    {'name': 'Arnav', 'attendance': 0},
    {'name': 'Amit', 'attendance': 1},
    {'name': 'Ruhal', 'attendance': 0},
  ];

  @override
  Widget build(BuildContext context) {
    final List<Student> students =
    staticData.map((data) => Student.fromMap(data)).toList();

    final ValueNotifier<List<Student>> studentNotifier =
    ValueNotifier(students);

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      body: ValueListenableBuilder<List<Student>>(
        valueListenable: studentNotifier,
        builder: (context, studentList, child) {
          return ListView.builder(
            itemCount: studentList.length,
            itemBuilder: (context, index) {
              final student = studentList[index];
              return ListTile(
                onTap: () {
                  final updated = List<Student>.from(studentList);
                  updated[index].attendance =
                  updated[index].attendance == 1 ? 0 : 1;
                  studentNotifier.value = List<Student>.from(updated);
                },
                leading: CircleAvatar(
                  backgroundColor:
                  student.attendance == 1 ? Colors.green : Colors.red,
                ),
                title: Text(student.name),
                trailing: Text(
                  student.attendance == 1 ? 'P' : 'A',
                  style: TextStyle(
                    color:
                    student.attendance == 1 ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}