import 'package:flutter/material.dart';
import 'package:quiz_app_dup/helper/functions.dart';
import 'package:quiz_app_dup/services/auth.dart';
import 'package:quiz_app_dup/views/signup.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import 'package:quiz_app_dup/views/home.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  AuthService authService = AuthService();

  bool isLoading = false;
  String errorMessage = ''; // To store the error message

  signIn() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
        errorMessage = ''; // Clear previous error message
      });

      await authService.signInEmailAndPass(email, password).then((val) {
        if (val != null) {
          setState(() {
            isLoading = false;
          });

          HelperFunctions.saveUserLoggedInDetails(isLoggedin: true);
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => const Home()));
        } else {
          setState(() {
            isLoading = false;
            errorMessage = 'Invalid email or password'; // Set error message
          });
        }
      }).catchError((error) {
        setState(() {
          isLoading = false;
          errorMessage = 'An error occurred. Please try again later.';
        });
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
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const Spacer(),
                    TextFormField(
                      validator: (val) {
                        return (val == null || val.isEmpty)
                            ? "Enter Correct email"
                            : null;
                      },
                      decoration: const InputDecoration(hintText: "Email"),
                      onChanged: (val) {
                        email = val;
                      },
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      obscureText: true,
                      validator: (val) {
                        return (val == null || val.isEmpty)
                            ? "Enter password"
                            : null;
                      },
                      decoration: const InputDecoration(hintText: "Password"),
                      onChanged: (val) {
                        password = val;
                      },
                    ),
                    const SizedBox(height: 24),

                    // SignIn Button
                    GestureDetector(
                      onTap: () {
                        signIn();
                      },
                      child: blueButton(context: context, label: "Sign In"),
                    ),

                    // Error message display
                    if (errorMessage.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          errorMessage,
                          style: const TextStyle(
                              color: Colors.red, fontSize: 16),
                        ),
                      ),

                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                          style: TextStyle(fontSize: 15),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Signup()));
                          },
                          child: const Text(
                            "Sign Up ",
                            style: TextStyle(
                                fontSize: 15, decoration: TextDecoration.underline),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 80)
                  ],
                ),
              ),
            ),
    );
  }
}
