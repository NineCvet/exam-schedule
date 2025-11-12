import 'exam.dart';

class SampleData {
  static List<Exam> getExams() {
    return [
      Exam(
        subjectName: 'Веројатност и Статистика',
        dateTime: DateTime(2025, 11, 15, 9, 0),
        examRoom: ['Лаб. 200АБ', 'Лаб. 200В'],
      ),
      Exam(
        subjectName: 'Менаџмент Информациски Системи',
        dateTime: DateTime(2025, 11, 18, 14, 0),
        examRoom: ['Барака 2.1', 'Барака 2.2'],
      ),
      Exam(
        subjectName: 'Koмпјутерска Графика',
        dateTime: DateTime(2025, 11, 20, 10, 30),
        examRoom: ['Лаб. 138'],
      ),
      Exam(
        subjectName: 'Бази на Податоци',
        dateTime: DateTime(2025, 11, 22, 9, 0),
        examRoom: ['Барака 3.1', 'Барака 3.2'],
      ),
      Exam(
        subjectName: 'Мобилни Информациски Системи',
        dateTime: DateTime(2025, 11, 25, 13, 0),
        examRoom: ['Лаб. 117', 'Лаб. 215'],
      ),
      Exam(
        subjectName: 'Архитектура и Организација на Компјутери',
        dateTime: DateTime(2025, 11, 27, 11, 0),
        examRoom: ['Барака 1', 'Барака 2.1', 'Барака 3.1'],
      ),
      Exam(
        subjectName: 'Компјутерски Мрежи',
        dateTime: DateTime(2025, 11, 29, 9, 30),
        examRoom: ['Лаб. 138'],
      ),
      Exam(
        subjectName: 'Автономна Роботика',
        dateTime: DateTime(2025, 12, 2, 14, 30),
        examRoom: ['Предавална 216'],
      ),
      Exam(
        subjectName: 'Мултимедијална Технологија',
        dateTime: DateTime(2025, 12, 5, 10, 0),
        examRoom: ['Лаб. 200АБ'],
      ),
      Exam(
        subjectName: 'Интегрирани Системи',
        dateTime: DateTime(2025, 12, 8, 15, 0),
        examRoom: ['Лаб. 12', 'Лаб. 13'],
      ),
      Exam(
        subjectName: 'Машинско Учење',
        dateTime: DateTime(2025, 11, 5, 10, 0),
        examRoom: ['Лаб. 2'],
      ),
      Exam(
        subjectName: 'Вештачка Интелигенција',
        dateTime: DateTime(2025, 11, 8, 13, 30),
        examRoom: ['Лаб. 3', 'Лаб. 12', 'Лаб. 13'],
      ),
    ];
  }
}