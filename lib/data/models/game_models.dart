import 'package:flutter/material.dart';

enum ChallengeType { mcq, mathSolve, codeFill, visualMatch }

class Question {
  final String id;
  final String question;
  final String? codeSnippet;
  final ChallengeType type;
  final List<String>? options;
  final String answer;
  final String explanation;
  final int difficulty;
  final String? hint;

  Question({
    required this.id,
    required this.question,
    this.codeSnippet,
    required this.type,
    this.options,
    required this.answer,
    required this.explanation,
    this.difficulty = 1,
    this.hint,
  });
}

class SubStage {
  final int id;
  final String title;
  final List<Question> questions;

  SubStage({required this.id, required this.title, required this.questions});
}

class GameLevel {
  final int id;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final List<SubStage> subStages;
  final int requiredXp;
  final Color color;
  final Color secondaryColor;

  GameLevel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.subStages,
    this.requiredXp = 0,
    required this.color,
    required this.secondaryColor,
  });

  int get totalQuestions =>
      subStages.fold(0, (sum, s) => sum + s.questions.length);
}
