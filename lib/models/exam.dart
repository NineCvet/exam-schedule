class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> examRoom;

  Exam({
    required this.subjectName,
    required this.dateTime,
    required this.examRoom,
  });

  bool get isPast {
    return dateTime.isBefore(DateTime.now());
  }

  String get formattedDate {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  String get formattedTime {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String getTimeRemaining() {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.isNegative) {
      return 'Испитот е завршен';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }
}