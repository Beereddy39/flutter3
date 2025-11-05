import 'package:flutter/material.dart';

void main() {
  runApp(const StudentGradeBook());
}

class Student {
  final String name;
  final String subject;
  final double grade;

  const Student({
    required this.name,
    required this.subject,
    required this.grade,
  });
}

class StudentGradeBook extends StatelessWidget {
  const StudentGradeBook({super.key});

  final List<Student> students = const [
    Student(name: 'Alice Johnson', subject: 'Math', grade: 92),
    Student(name: 'Bob Smith', subject: 'Science', grade: 85),
    Student(name: 'Charlie Brown', subject: 'English', grade: 78),
    Student(name: 'Diana Ross', subject: 'History', grade: 88),
    Student(name: 'Ethan Hunt', subject: 'Physics', grade: 95),
  ];

  void _showGradeDialog(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Icon(
          Icons.check_circle_outline,
          color: Colors.green,
          size: 50,
        ),
        content: Text(
          '${student.name} scored ${student.grade} in ${student.subject}!',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB23A48),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Grade Book',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Student Grade Book',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFB23A48),
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final s = students[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFB23A48),
                    child: Text(
                      s.name[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    s.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    '${s.subject} - Grade: ${s.grade}',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  trailing: ElevatedButton(
                    onPressed: () => _showGradeDialog(context, s),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text(
                      'View Grade',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
