import 'package:flutter/material.dart';
import 'package:quiz_app_dup/helper/functions.dart';
import 'package:quiz_app_dup/views/home.dart';
import 'package:quiz_app_dup/views/signin.dart';
import 'package:firebase_core/firebase_core.dart'; // Import Firebase package
import 'firebase_options.dart';  // Automatically generated file for Firebase options

void main() async {
  // Ensure widgets are bound and Firebase is initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase with options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // This should be generated for your platform
  );
  
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    checkUserLoggedInStatus();
  }

  checkUserLoggedInStatus() async {
    bool loggedIn = await HelperFunctions.getUserLoggedInDetails() ?? false; // Default to false if null
    setState(() {
      isLoggedIn = loggedIn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const Home() : const Signin(), // Simplified conditional logic
    );
  }
}
