import 'package:flutter/material.dart';

class Goal {
  final String title;
  final String category;
  final List<String> steps;

  const Goal({
    required this.title,
    required this.category,
    required this.steps,
  });

  static const List<String> categories = [
    'Study',
    'Health',
    'Productivity',
    'Lifestyle',
    'Personal Growth',
    'Other',
  ];

  static IconData iconFor(String category) {
    switch (category) {
      case 'Study':
        return Icons.school;
      case 'Health':
        return Icons.monitor_heart_outlined;
      case 'Productivity':
        return Icons.event_available_outlined;
      case 'Lifestyle':
        return Icons.eco_outlined;
      case 'Personal Growth':
        return Icons.bar_chart_rounded;
      default:
        return Icons.more_horiz;
    }
  }

  /// Same map shape that HomeScreen already uses for its tasks.
  /// [expanded] true opens the micro-steps list on Home right away.
  Map<String, dynamic> toTaskMap({bool expanded = false}) {
    return {
      'title': title,
      'category': category,
      'completed': false,
      'expanded': expanded,
      'steps': steps
          .map((step) => {
        'title': step,
        'completed': false,
      })
          .toList(),
    };
  }

  /// Hardcoded sample plan. Replace later with real logic or an AI call.
  static List<String> sampleSteps(String title, String category) {
    if (category == 'Study') {
      return [
        'Gather my syllabus and study materials',
        'Identify the topics I need to study',
        'Study Topic 1 for 25 minutes',
        'Take a 5-minute break',
        'Review my notes and summarize key points',
      ];
    }

    return [
      'Write down what "$title" looks like when it is done',
      'Gather what I need to get started',
      'Work on it for 25 minutes',
      'Take a 5-minute break',
      'Review my progress and plan the next step',
    ];
  }
}