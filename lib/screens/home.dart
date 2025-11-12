import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatelessWidget {
  final String indexNumber;

  const HomeScreen({
    super.key,
    required this.indexNumber,
  });

  @override
  Widget build(BuildContext context) {
    final exams = SampleData.getExams();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за Испити - $indexNumber'),
        backgroundColor: const Color.fromARGB(255, 205, 26, 79),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              return ExamCard(exam: exams[index]);
            },
          ),

          // Badge at bottom
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.assignment, color: Color.fromARGB(255, 205, 26, 79)),
                      SizedBox(width: 8),
                      Text(
                        'Вкупен Број Испити',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 205, 26, 79),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      exams.length.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}