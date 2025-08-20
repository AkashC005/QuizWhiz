import 'package:flutter/material.dart';
import 'package:quiz_app_dup/services/database.dart';
import 'package:quiz_app_dup/views/create_quiz.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:quiz_app_dup/views/play_quiz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Stream<QuerySnapshot>? quizStream;
  DatabaseService databaseService = DatabaseService();

Widget quizList() {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: StreamBuilder<QuerySnapshot>(
      stream: quizStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return const Center(child: Text('Error loading quizzes'));
        } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No quizzes available'));
        } else {
          var docs = snapshot.data!.docs;
          
          // Using LayoutBuilder to check screen size and adjust layout accordingly
          return LayoutBuilder(
            builder: (context, constraints) {
              bool isWeb = constraints.maxWidth > 600; // Check if it's a web screen

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isWeb ? 4 : 2, // 4 for web, 2 for mobile
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: isWeb ? 1.0 : 0.8, // Adjusted for web, same for mobile
                ),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  return QuizTile(
                    imgUrl: docs[index]["quizImagUrl"],
                    title: docs[index]["quizTitle"],
                    desc: docs[index]["quizDesc"],
                    quizid: docs[index]["quizId"],
                  );
                },
              );
            },
          );
        }
      },
    ),
  );
}


  @override
  void initState() {
    super.initState();
    databaseService.getQuizData().then((val) {
      setState(() {
        quizStream = val;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light grey background
      appBar: AppBar(
        title: appBar(context),
        backgroundColor: const Color(0xFF6200EA), // Purple color
        elevation: 0.0,
      ),
      body: quizList(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6200EA), // Purple color
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateQuiz()),
          );
        },
      ),
    );
  }
}

class QuizTile extends StatelessWidget {
  final String imgUrl;
  final String title;
  final String desc;
  final String quizid;

  const QuizTile({
    super.key,
    required this.imgUrl,
    required this.title,
    required this.desc,
    required this.quizid,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PlayQuiz(quizid)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.network(
                imgUrl,
                fit: BoxFit.cover,
                height: 140,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
