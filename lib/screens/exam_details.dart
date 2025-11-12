import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: const Color.fromARGB(255, 205, 26, 79),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 4,
                color: Color.fromARGB(255, 244, 210, 226),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.book,
                        size: 40,
                        color: Color.fromARGB(255, 223, 100, 155),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          exam.subjectName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Card(
                elevation: 4,
                color: exam.isPast ? Colors.grey.shade100 : Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    children: [
                      Icon(
                        exam.isPast ? Icons.check_circle : Icons.timer,
                        size: 40,
                        color: exam.isPast ? Colors.grey : Colors.green,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Преостанато време',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              exam.getTimeRemaining(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: exam.isPast ? Colors.grey : Colors.green.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Датум и Време',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              
              Row(
                children: [
                  const Icon(Icons.calendar_today, color: Color.fromARGB(255, 223, 100, 155)),
                  const SizedBox(width: 12),
                  const SizedBox(width: 8),
                  Text(
                    exam.formattedDate,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const Divider(height: 24, thickness: 1),
              
              Row(
                children: [
                  const Icon(Icons.access_time, color: Color.fromARGB(255, 223, 100, 155)),
                  const SizedBox(width: 12),
                  const SizedBox(width: 8),
                  Text(
                    exam.formattedTime,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),

              const Text(
                'Простории',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              
              ...exam.examRoom.asMap().entries.map((entry) {
                int index = entry.key;
                String venue = entry.value;
                bool isLast = index == exam.examRoom.length - 1;
                
                return Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Color.fromARGB(255, 223, 100, 155),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            venue,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (!isLast) const Divider(height: 24, thickness: 1),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}