import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  // 1. Update Constructor to accept the function
  const StartScreen(this.startQuiz, {super.key});

  // 2. Define the function variable
  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface, 
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/25.png', 
              height: 300,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            
            Text(
              'Think you are an Otaku Master?',
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            
            Text(
              'Test your anime Smarts innit?',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              // 3. FIX: Call the parent function directly
              // No more 'Navigator.push' or 'tapStart' needed!
              onPressed: startQuiz,
              
              icon: const Icon(Icons.bolt), 
              label: const Text('勝負だ! / Shoubu da'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}