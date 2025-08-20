import 'package:flutter/material.dart';
import 'package:quiz_app_dup/views/home.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:share_plus/share_plus.dart';
import 'package:screenshot/screenshot.dart';

class ResultsPage extends StatelessWidget {
  final int correct;
  final int incorrect;
  final int notAttempted;
  final int total;
  final List<String> userAnswers;

  ResultsPage({
    required this.correct,
    required this.incorrect,
    required this.notAttempted,
    required this.total,
    required this.userAnswers,
    super.key,
  });

  final ScreenshotController screenshotController = ScreenshotController();

  String getFeedback() {
    double scorePercentage = (correct / total) * 100;

    if (scorePercentage >= 80) {
      return "Great job! 🎉";
    } else if (scorePercentage >= 50) {
      return "Good effort! Keep practicing. 😊";
    } else {
      return "Try again! You'll get better with practice. 💪";
    }
  }

  Future<void> shareScreenshot(BuildContext context) async {
    try {
      final imageFile = await screenshotController.capture();
      if (imageFile != null) {
        await Share.shareXFiles(
          [XFile.fromData(imageFile, mimeType: 'image/png')],
          text: "Check out my quiz results!",
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to share screenshot. Please try again later."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Screenshot(
      controller: screenshotController,
      child: Scaffold(
        appBar: AppBar(
        title: appBar(context),
        backgroundColor: const Color(0xFF6200EA), // Purple color
        elevation: 0.0,
      ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade800, Colors.blue.shade400],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Feedback Text with animation
              Text(
                getFeedback(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              // Animated Score Circle
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: correct.toDouble()),
                duration: const Duration(seconds: 2),
                builder: (context, value, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: value / total,
                        strokeWidth: 12,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation(Colors.green),
                      ),
                      Text(
                        "${value.toInt()} / $total",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              // Stats Grid with improved design
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    statRow("Total Questions", total, Colors.blue),
                    statRow("Correct Answers", correct, Colors.green),
                    statRow("Incorrect Answers", incorrect, Colors.red),
                    statRow("Not Attempted", notAttempted, Colors.orange),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Buttons with new styling
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                icon: const Icon(Icons.share, color: Colors.white),
                label: const Text(
                  "Share Your Score",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () => shareScreenshot(context),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                icon: const Icon(Icons.home, color: Colors.white),
                label: const Text(
                  "Back to Home",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const Home()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statRow(String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          Text(
            "$value",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
