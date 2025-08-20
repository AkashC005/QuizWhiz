import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  Future<void> addQuizData(Map<String, String> quizData, String quizId) async {
    try {
      await FirebaseFirestore.instance
          .collection("Quiz")
          .doc(quizId)
          .set(quizData);
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> addQuestionData(Map<String, String> questionData, String quizId) async {
    try {
      await FirebaseFirestore.instance
          .collection("Quiz")
          .doc(quizId)
          .collection("QNA")
          .add(questionData);
    } catch (e) {
      print(e.toString());
    }
  }

getQuizData() async {
  return FirebaseFirestore.instance
      .collection("Quiz")
      .snapshots(); // Use `snapshots()` to return a stream
}


  Future<QuerySnapshot> getQuestionData(String quizId) async {
    try {
      return await FirebaseFirestore.instance
          .collection("Quiz")
          .doc(quizId)
          .collection("QNA")
          .get();
    } catch (e) {
      print(e.toString());
      return Future.error("Error fetching data");
    }
  }
}
