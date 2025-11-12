# Exam Scheduler App

A Flutter mobile application for managing and tracking university exam schedules. Built as part of the Mobile Information Systems course.

## Features

- **Exam List View**: Display all upcoming and past exams in a clean, organized interface
- **Exam Details**: View comprehensive information about each exam including:
  - Subject name
  - Date and time
  - Exam venues/rooms
  - Time remaining until exam
- **Status Tracking**: 
  - Visual indicators for upcoming vs. completed exams
  - Countdown timer showing days and hours remaining
  - "Completed" badges for past exams
- **Sorting**: Exams automatically sorted by date (earliest first)
- **Total Counter**: Bottom badge showing total number of exams
- **Responsive UI**: Color-coded cards with pink theme for upcoming exams, grey for past exams

## Design

- **Color Scheme**: Pink and grey theme with Material Design principles
- **UI Elements**:
  - Card-based layout with accent bars
  - Icon indicators for dates, times, and locations
  - Status icons (schedule/check circle)
  - Floating total exams badge

## Technologies

- **Framework**: Flutter
- **Language**: Dart
- **Architecture**: Widget-based component structure
- **State Management**: StatelessWidget with immutable data