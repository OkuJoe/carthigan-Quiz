class QnzStruct {
const QnzStruct ({required this.questionText ,required this.answers});

final String questionText;
final List <String> answers;

List<String> getShuffledAnswers() {
    // 2. Correct syntax to create a copy of the list
    final shuffledList = List.of(answers); 
    
    // 3. Shuffle the new copy
    shuffledList.shuffle(); 
    
    // 4. Return the shuffled list
    return shuffledList;
  }


}

