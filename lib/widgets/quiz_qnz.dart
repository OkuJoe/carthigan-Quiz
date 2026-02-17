import 'package:flutter/material.dart';
import 'package:ani_quiz/data/category_data.dart';
//import 'package:ani_quiz/data/questions.dart'; // Ensure this has your questions list
import 'package:ani_quiz/data/qnz_asked.dart';
import 'package:ani_quiz/screens/start_screen.dart';
import 'package:ani_quiz/screens/categories_screen.dart';
import 'package:ani_quiz/screens/questions_screen.dart';
import 'package:ani_quiz/screens/results_screen.dart'; // You'll need to create this file
//import 'package:ani_quiz/screens/results_screen.dart';
class AniQuiz extends StatefulWidget {
  const AniQuiz({super.key});

  @override
  State<AniQuiz> createState() {
    return _AniQuizState();
  }
}

class _AniQuizState extends State<AniQuiz> {
  // State 1: Which screen is visible?
  var activeScreen = 'start-screen';
  
  // State 2: Store user progress
  final List<String> selectedAnswers = [];
  CategoryData? selectedCategory; // To remember which genre they picked

  // --- NAVIGATION FUNCTIONS ---

  // 1. Start -> Categories
  void switchScreen() {
    setState(() {
      activeScreen = 'categories-screen';
    });
  }

  // 2. Categories -> Questions
  void selectCategory(CategoryData category) {
    setState(() {
      selectedCategory = category; // Save the choice (Naruto, Bleach, etc.)
      activeScreen = 'questions-screen';
    });
  }

  // 3. Questions -> Results
  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    // Logic: Check if we are done
    // Note: You might want to filter 'questionsAsked' by category later!
    if (selectedAnswers.length == questionsAsked.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  // 4. Results -> Start (Restart)
  void restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      selectedCategory = null;
      activeScreen = 'start-screen'; // Or 'categories-screen' if you prefer
    });
  }

  @override
  Widget build(BuildContext context) {
    // --- SCREEN SWITCHING LOGIC ---
    Widget screenWidget = StartScreen(switchScreen); // Default

    if (activeScreen == 'categories-screen') {
      screenWidget = CategoriesScreen(
        onSelectCategory: selectCategory, // Pass the function down
      );
    }

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(
        onSelectAnswer: chooseAnswer, // Pass the function down
      );
    }

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 78, 13, 151), // Deep Purple
                Color.fromARGB(255, 107, 15, 168),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget, // Display the calculated widget
        ),
      ),
    );
  }
}