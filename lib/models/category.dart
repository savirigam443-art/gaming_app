import 'package:flutter/material.dart';
import 'question.dart';

class QuizCategory {
  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final Color accentColor;
  final List<QuizQuestion> questions;

  const QuizCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.accentColor,
    required this.questions,
  });
}
