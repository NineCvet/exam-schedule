import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(const ExamSchedulerApp());
}

class ExamSchedulerApp extends StatelessWidget {
  const ExamSchedulerApp({super.key});
  static const String index = '211089';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за Испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(148, 245, 61, 101)),
        useMaterial3: true,
      ),
      home: const HomeScreen(
        indexNumber: index, 
      ),
    );
  }
}