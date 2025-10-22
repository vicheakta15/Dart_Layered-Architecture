import 'dart:io';
import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

     while (true) { 
      stdout.write('Enter player name (or press Enter to quit): ');  
      String? playerName = stdin.readLineSync();  
      if (playerName == null || playerName.isEmpty) break;  

      quiz.resetAnswers();

    for (var question in quiz.questions) {
      print('Question: ${question.title}');
      print('Choices: ${question.choices}');
      stdout.write('Your answer: ');
      String? userInput = stdin.readLineSync();

      // Check for null input
      if (userInput != null && userInput.isNotEmpty) {
        Answer answer = Answer(question: question, answerChoice: userInput);
        quiz.addAnswer(answer);
      } else {
        print('No answer entered. Skipping question.');
      }

      print('');
    }

    quiz.addOrUpdateSubmission(playerName); 

      Submission sub = quiz.submissions[playerName]!;  
      print(
          '${sub.playerName}\'s score: ${sub.scoreInPoints} points (${sub.scoreInPercentage.toStringAsFixed(2)}%)'); 

      print('\n--- All Player Scores ---'); 
      quiz.submissions.forEach((name, s) {
        print(
            '$name: ${s.scoreInPoints} points (${s.scoreInPercentage.toStringAsFixed(2)}%)'); 
      });

      print('');  
    }
  }
}
 