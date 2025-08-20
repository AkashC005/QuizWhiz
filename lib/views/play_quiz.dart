import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quiz_app_dup/models/question_model.dart';
import 'package:quiz_app_dup/services/database.dart';
import 'package:quiz_app_dup/widgets/quiz_play_widgets.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:quiz_app_dup/views/results.dart';

class PlayQuiz extends StatefulWidget {
  final String quizId;
  const PlayQuiz(this.quizId, {super.key});

  @override
  State<PlayQuiz> createState() => _PlayQuizState();
}

int _total = 0;
int _correct = 0;
int _incorrect = 0;
int _notAttempted = 0;
List<String> userAnswers = [];

class _PlayQuizState extends State<PlayQuiz> {
  final DatabaseService databaseService = DatabaseService();
  QuerySnapshot? questionsSnapshot;
  bool isLoading = true;
  List<QuestionModel> questionModels = [];
  int currentQuestionIndex = 0;

  Timer? questionTimer;
  int timerSeconds = 30;

  @override
  void initState() {
    super.initState();
    databaseService.getQuestionData(widget.quizId).then((value) {
      setState(() {
        questionsSnapshot = value;
        if (questionsSnapshot != null) {
          questionModels = questionsSnapshot!.docs.map((doc) {
            return getQuestionModelFromDatasnapshot(doc);
          }).toList();
          _total = questionModels.length;
          _correct = 0;
          _incorrect = 0;
          _notAttempted = _total;
          userAnswers = List<String>.filled(_total, "", growable: false);
        }
        isLoading = false;
        startTimer(); // Start the timer after questions are loaded
      });
    });
  }

  QuestionModel getQuestionModelFromDatasnapshot(DocumentSnapshot questionSnapshot) {
    final data = questionSnapshot.data() as Map<String, dynamic>;

    String question = data["question"] ?? "";
    String option1 = data["option1"] ?? "";
    String option2 = data["option2"] ?? "";
    String option3 = data["option3"] ?? "";
    String option4 = data["option4"] ?? "";

    List<String> options = [option1, option2, option3, option4];
    options.shuffle();

    String correctOption = options.firstWhere((option) => option == option1, orElse: () => "");

    return QuestionModel(
      question: question,
      option1: options[0],
      option2: options[1],
      option3: options[2],
      option4: options[3],
      correctOption: correctOption,
    );
  }

  void handleOptionSelection(int index, String selectedOption) {
    setState(() {
      if (!questionModels[index].answered) {
        questionModels[index].answered = true;
        if (selectedOption == questionModels[index].correctOption) {
          _correct++;
          showFeedback(true);
        } else {
          _incorrect++;
          showFeedback(false);
        }
        _notAttempted--;
        userAnswers[index] = selectedOption;
      }
    });
  }

  void startTimer() {
    timerSeconds = 15;
    questionTimer?.cancel();
    questionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (timerSeconds > 0) {
          timerSeconds--;
        } else {
          timer.cancel();
          autoSubmitAnswer();
        }
      });
    });
  }

  void autoSubmitAnswer() {
    if (!questionModels[currentQuestionIndex].answered) {
      setState(() {
        _notAttempted--;
        userAnswers[currentQuestionIndex] = ""; // Mark as unanswered
        questionModels[currentQuestionIndex].answered = true;
      });
    }
    if (currentQuestionIndex < _total - 1) {
      setState(() {
        currentQuestionIndex++;
        startTimer(); // Start the timer for the next question
      });
    } else {
      submitQuiz();
    }
  }

  void submitQuiz() {
    questionTimer?.cancel();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsPage(
          correct: _correct,
          incorrect: _incorrect,
          notAttempted: _notAttempted,
          total: _total,
          userAnswers: userAnswers,
        ),
      ),
    );
  }

  void showFeedback(bool isCorrect) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isCorrect ? "Correct!" : "Incorrect!"),
        backgroundColor: isCorrect ? Colors.green : Colors.red,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  void dispose() {
    questionTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: appBar(context),
        backgroundColor: const Color(0xFF6200EA),
        elevation: 0.0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timer and Stats Row
            Container(
              margin: const EdgeInsets.all(8.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatTile(label: "Total", value: _total),
                  StatTile(label: "Correct", value: _correct),
                  StatTile(label: "Incorrect", value: _incorrect),
                  StatTile(label: "Unattempted", value: _notAttempted),
                  Row(
                    children: [
                      const Icon(Icons.timer, color: Colors.red),
                      const SizedBox(width: 4),
                      Text(
                        "$timerSeconds s",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white70, thickness: 1.5),
            // Question Tile
            Expanded(
              child: QuizPlayTile(
                questionModel: questionModels[currentQuestionIndex],
                index: currentQuestionIndex,
                onOptionSelected: handleOptionSelection,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (currentQuestionIndex < _total - 1) {
            setState(() {
              currentQuestionIndex++;
              startTimer(); // Start timer for the next question
            });
          } else {
            submitQuiz();
          }
        },
        backgroundColor: currentQuestionIndex < _total - 1 ? Colors.blue : Colors.green,
        child: Icon(currentQuestionIndex < _total - 1 ? Icons.navigate_next : Icons.check),
      ),
    );
  }
}


class QuizPlayTile extends StatefulWidget {
  final QuestionModel questionModel;
  final int index;
  final Function(int, String) onOptionSelected;

  const QuizPlayTile({
    required this.questionModel,
    required this.index,
    required this.onOptionSelected,
    super.key,
  });

  @override
  State<QuizPlayTile> createState() => _QuizPlayTileState();
}

class _QuizPlayTileState extends State<QuizPlayTile> {
  String optionSelected = "";

  @override
  Widget build(BuildContext context) {
    QuestionModel questionModel = widget.questionModel;

    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Q${widget.index + 1}: ${questionModel.question}",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          buildOptionTile(questionModel.option1, "A"),
          const SizedBox(height: 8),
          buildOptionTile(questionModel.option2, "B"),
          const SizedBox(height: 8),
          buildOptionTile(questionModel.option3, "C"),
          const SizedBox(height: 8),
          buildOptionTile(questionModel.option4, "D"),
        ],
      ),
    );
  }

  Widget buildOptionTile(String option, String label) {
    Color tileColor = Colors.white;

    if (widget.questionModel.answered) {
      if (option == widget.questionModel.correctOption) {
        tileColor = Colors.green.withOpacity(0.8);
      } else if (option == optionSelected) {
        tileColor = Colors.red.withOpacity(0.8);
      }
    }

    return GestureDetector(
      onTap: widget.questionModel.answered
          ? null
          : () {
              setState(() {
                optionSelected = option;
              });
              widget.onOptionSelected(widget.index, option);
            },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: tileColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              "$label.",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                option,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
