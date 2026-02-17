import 'package:flutter/material.dart';
//import 'package:ani_quiz/data/questions.dart'; // Make sure this matches your file name (e.g., actual_data.dart)
//import 'package:ani_quiz/widgets/questions_summary.dart'; // Import the summary widget we made
import 'package:ani_quiz/data/qnz_asked.dart';
import 'package:ani_quiz/widgets/qnz_summary.dart';
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key, 
    required this.chosenAnswers, 
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onRestart;

  // 1. Logic: This function creates the list of data needed for the summary
  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questionsAsked[i].questionText, // Access the question text
        'correct_answer': questionsAsked[i].answers[0], // Assumes the first answer is always the correct one in your data
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(BuildContext context) {
    // 2. generate the data
    final summaryData = getSummaryData(); 
    
    // 3. Calculate the score
    final numTotalQuestions = questionsAsked.length;
    final numCorrectQuestions = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 4. Display the Score
            Text(
              'You answered $numCorrectQuestions out of $numTotalQuestions questions correctly!',
              style: const TextStyle(
                color: Color.fromARGB(255, 230, 200, 253),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // 5. Use the Summary Widget (Pass the calculated data)
            QuestionsSummary(summaryData),
            
            const SizedBox(height: 30),
            
            // 6. Restart Button
            TextButton.icon(
              onPressed: onRestart,
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text('Restart Quiz'),
            )
          ],
        ),
      ),
    );
  }
}