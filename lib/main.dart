import 'package:flutter/material.dart';
import 'package:ani_quiz/widgets/quiz_qnz.dart';// 1. Import your "Brain" widget file

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Load AniQuiz, not StartScreen
    return const AniQuiz(); 
  }
}