class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points; 
  Question({
    required this.title,
    required this.choices,
    required this.goodChoice,
    this.points = 1,  
  });
}

class Answer {
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice});

  bool isGood() {
    return this.answerChoice == question.goodChoice;
  }

  int getPoints() {  
    return isGood() ? question.points : 0; 
  }
}

class Submission {
  String playerName;
  int scoreInPoints;
  double scoreInPercentage;

  Submission({
    required this.playerName,
    required this.scoreInPoints,
    required this.scoreInPercentage,
  });
}

class Quiz {
  List<Question> questions;
  List<Answer> answers = [];
  Map<String, Submission> submissions = {}; 

  Quiz({required this.questions});

  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  int getTotalPoints() {  
    int total = 0;
    for (var q in questions) {
      total += q.points;
    }
    return total;
  }

  int getScoreInPoints() {  
    int totalScore = 0;
    for (Answer answer in answers) {
      totalScore += answer.getPoints();
    }
    return totalScore;
  }

  int getScoreInPercentage() {  
    int totalScore = getScoreInPoints();  
    int totalPoints = getTotalPoints();  
    if (totalPoints == 0) return 0; 
    return ((totalScore / totalPoints) * 100).toInt(); 
  }

  void addOrUpdateSubmission(String playerName) {
    int points = getScoreInPoints();
    double percent = getScoreInPercentage().toDouble();
    submissions[playerName] = Submission(
        playerName: playerName, scoreInPoints: points, scoreInPercentage: percent);
  }

  void resetAnswers() {
    answers = [];
  }
}
