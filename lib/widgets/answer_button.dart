import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton ({super.key,required this.answerText,required this.onTapped});
  final String answerText;
   final void Function () onTapped;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onTapped, 
    style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.onSurface,foregroundColor: Theme.of(context).colorScheme.onSecondaryContainer),
    child:Text(answerText,textAlign: TextAlign.center,) );
  }
}