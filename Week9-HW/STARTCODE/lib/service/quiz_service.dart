import 'package:w9_practice/model/player_answer.dart';

import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  List<PlayerAnswer> playerAnswers = [];

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

void setPlayerAnswer(String questionId, String choiceId){
  PlayerAnswer playerAnswer = PlayerAnswer(
    questionId: questionId,
    choiceId: choiceId);

    playerAnswers.add(playerAnswer);
}
int get score {
  int total = 0;

  for(Question question in quiz.questions){
    for (PlayerAnswer answer in playerAnswers){
      if(answer.questionId == question.id && answer.choiceId == question.goodAnswer){
        total++ ;
      }
    }
  }
  return total;
}
void resetAnswer(){
  playerAnswers.clear();
}
}
