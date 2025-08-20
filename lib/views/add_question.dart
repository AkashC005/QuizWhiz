import 'package:flutter/material.dart';
import 'package:quiz_app_dup/services/database.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddQuestion extends StatefulWidget {
  final String quizId;

  const AddQuestion({super.key, required this.quizId});

  @override
  State<AddQuestion> createState() => _AddQuestionState();
}

class _AddQuestionState extends State<AddQuestion> {
  final _formKey = GlobalKey<FormState>();
  String question = '';
  String option1 = '';
  String option2 = '';
  String option3 = '';
  String option4 = '';
  DatabaseService databaseService = DatabaseService();
  bool isLoading = false;

  Future<bool> checkIfQuizHasQuestions() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('Quiz')
        .doc(widget.quizId)
        .collection('QNA')
        .get();

    return snapshot.docs.isNotEmpty;
  }

  uploadQuestionData() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      Map<String, String> questionMap = {
        "question": question,
        "option1": option1,
        "option2": option2,
        "option3": option3,
        "option4": option4,
      };
      await databaseService.addQuestionData(questionMap, widget.quizId).then((value) {
        setState(() {
          isLoading = false;
        });
      });
    }
  }

  submitQuiz() async {
    bool hasQuestions = await checkIfQuizHasQuestions();

    if (!hasQuestions) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Error"),
          content: const Text("You need to add at least one question before submitting the quiz."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: appBar(context),
        backgroundColor: Colors.teal,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.greenAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        _buildTitle("Add a New Question"),
                        const SizedBox(height: 20),
                        _buildTextField(
                          hintText: "Question",
                          validatorMessage: "Enter a valid question",
                          onChanged: (val) => question = val,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          hintText: "Option 1 (Correct Answer)",
                          validatorMessage: "Enter option 1",
                          onChanged: (val) => option1 = val,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          hintText: "Option 2",
                          validatorMessage: "Enter option 2",
                          onChanged: (val) => option2 = val,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          hintText: "Option 3",
                          validatorMessage: "Enter option 3",
                          onChanged: (val) => option3 = val,
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          hintText: "Option 4",
                          validatorMessage: "Enter option 4",
                          onChanged: (val) => option4 = val,
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            _buildActionButton(
                              label: "Add Question",
                              onPressed: uploadQuestionData,
                              color: Colors.teal,
                            ),
                            const SizedBox(width: 16),
                            _buildActionButton(
                              label: "Submit",
                              onPressed: submitQuiz,
                              color: Colors.green,
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    required String validatorMessage,
    required Function(String) onChanged,
  }) {
    return TextFormField(
      validator: (val) => (val == null || val.isEmpty) ? validatorMessage : null,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        hintStyle: const TextStyle(color: Colors.grey),
      ),
      onChanged: onChanged,
    );
  }

  Widget _buildTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
