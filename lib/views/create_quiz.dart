import 'package:flutter/material.dart';
import 'package:quiz_app_dup/services/database.dart';
import 'package:quiz_app_dup/views/add_question.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:random_string/random_string.dart';

class CreateQuiz extends StatefulWidget {
  const CreateQuiz({super.key});

  @override
  State<CreateQuiz> createState() => _CreateQuizState();
}

class _CreateQuizState extends State<CreateQuiz> {
  final _formKey = GlobalKey<FormState>();
  String quizImageUrl = '';
  String quizTitle = '';
  String quizDescription = '';
  String quizId = '';

  DatabaseService databaseService = DatabaseService();

  bool isLoading = false;

  createQuizOnline() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        isLoading = true;
      });

      quizId = randomAlphaNumeric(16);

      Map<String, String> quizMap = {
        "quizId": quizId,
        "quizImagUrl": quizImageUrl,
        "quizTitle": quizTitle,
        "quizDesc": quizDescription,
      };

      await databaseService.addQuizData(quizMap, quizId).then((val) {});
      setState(() {
        isLoading = false;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) =>  AddQuestion(quizId: quizId)),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: appBar(context),
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    TextFormField(
                      validator: (val) {
                        return (val == null || val.isEmpty)
                            ? "Enter Image Url"
                            : null;
                      },
                      decoration: const InputDecoration(
                        hintText: "Quiz Image Url",
                      ),
                      onChanged: (val) {
                        quizImageUrl = val;
                      },
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      validator: (val) {
                        return (val == null || val.isEmpty)
                            ? "Enter Quiz Title"
                            : null;
                      },
                      decoration: const InputDecoration(
                        hintText: "Quiz Title",
                      ),
                      onChanged: (val) {
                        quizTitle = val;
                      },
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      validator: (val) {
                        return (val == null || val.isEmpty)
                            ? "Enter Quiz Description"
                            : null;
                      },
                      decoration: const InputDecoration(
                        hintText: "Quiz Description",
                      ),
                      onChanged: (val) {
                        quizDescription = val;
                      },
                    ),
                    const SizedBox(height: 6),
                    const Spacer(),
                    GestureDetector(
                      onTap: (){
                        createQuizOnline();
                      }, child: blueButton(
                        context: context,
                        label: "Create Quiz"
                    
                        )),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
    );
  }
}
