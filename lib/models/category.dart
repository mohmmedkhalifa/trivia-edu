import 'package:flutter/material.dart';

class TriviaCategory {
  final int? id;
  final String name;
  final String key;
  final IconData icon;
  final Color color;

  const TriviaCategory({
    this.id,
    required this.name,
    required this.key,
    required this.icon,
    required this.color,
  });

  static const List<TriviaCategory> all = [
    TriviaCategory(
      id: null,
      name: 'Random',
      key: 'category_random',
      icon: Icons.shuffle_rounded,
      color: Color(0xFF7C4DFF),
    ),
    TriviaCategory(
      id: 17,
      name: 'Science & Nature',
      key: 'category_science',
      icon: Icons.biotech_rounded,
      color: Color(0xFF39FF14),
    ),
    TriviaCategory(
      id: 18,
      name: 'Computers',
      key: 'category_computers',
      icon: Icons.computer_rounded,
      color: Color(0xFF00BCD4),
    ),
    TriviaCategory(
      id: 19,
      name: 'Mathematics',
      key: 'category_mathematics',
      icon: Icons.functions_rounded,
      color: Color(0xFFFFB300),
    ),
    TriviaCategory(
      id: 23,
      name: 'History',
      key: 'category_history',
      icon: Icons.history_rounded,
      color: Color(0xFFFF6F00),
    ),
    TriviaCategory(
      id: 22,
      name: 'Geography',
      key: 'category_geography',
      icon: Icons.public_rounded,
      color: Color(0xFF4CAF50),
    ),
  ];
}
