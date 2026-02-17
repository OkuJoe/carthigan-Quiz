import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import your actual data and widgets
//import 'package:ani_quiz/data/questions.dart'; // Make sure this points to your questions file
import 'package:ani_quiz/widgets/answer_button.dart'; // Make sure this points to your button widget
import 'package:ani_quiz/data/qnz_asked.dart';
//import 'package:ani_quiz/data/qnz_struct.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer, // We need this to track answers later
  });

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    // 1. Send the selected answer to the parent widget (where we track score)
    widget.onSelectAnswer(selectedAnswer);

    // 2. Update the state to show the next question
    setState(() {
      currentQuestionIndex++; 
    });
  }

  @override
  Widget build(BuildContext context) {
    // Safety Check: If we run out of questions, don't crash
    if (currentQuestionIndex >= questionsAsked.length) {
      return const Center(child: Text('No more questions!'));
    }

    final currentQuestion = questionsAsked[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Let Us Roll With The Qnz',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onPrimary),
      ),
      body: SizedBox(
        width: double.infinity, // Ensures the column takes full width
        child: Container(
          margin: const EdgeInsets.all(40), // Add spacing from edges
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center vertically
            crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch buttons to fill width
            children: [
              Text(
                currentQuestion.questionText,
                style: GoogleFonts.lato(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              
              // 3. Generate buttons dynamically from the list of answers
              // We use ... (spread operator) to pull the buttons out of the list
              ...currentQuestion.getShuffledAnswers().map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10), // Spacing between buttons
                  child: AnswerButton(
                    answerText: item,
                    onTapped: () {
                      answerQuestion(item);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}