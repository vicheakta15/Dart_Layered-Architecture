import 'dart:io';
import 'dart:convert';
import '../domain/quiz.dart';

class QuizRepository {
  String filePath; 

  QuizRepository({required this.filePath}); 

  Future<Quiz> readQuiz() async { 
    String content = await File(filePath).readAsString(); 
    Map<String, dynamic> data = jsonDecode(content); 
    List<Question> questions = []; 
    for (var q in data['questions']) {
      questions.add(Question(
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        points: q['points'] ?? 1, 
      ));
    }

    Quiz quiz = Quiz(questions: questions); 

    if (data['submissions'] != null) { 
      for (var s in data['submissions']) {
        quiz.submissions[s['playerName']] = Submission(
          playerName: s['playerName'],
          scoreInPoints: s['scoreInPoints'],
          scoreInPercentage: s['scoreInPercentage'].toDouble(),
        );
      }
    }

    return quiz; 
  }
}
