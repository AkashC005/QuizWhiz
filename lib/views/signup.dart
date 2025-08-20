import 'package:flutter/material.dart';
import 'package:quiz_app_dup/helper/functions.dart';
import 'package:quiz_app_dup/views/home.dart';
import 'package:quiz_app_dup/views/signin.dart';
import 'package:quiz_app_dup/widgets/widgets.dart';
import "package:quiz_app_dup/services/auth.dart";

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String password = '';
  AuthService authService = AuthService();
  bool isLoading= false;


  

  signUp() async{
    if (_formKey.currentState!.validate()) {

      setState(() {
        isLoading = true;
      });

      await authService.signUpwithEmailAndPassword(email, password).then((val) {
        if (val != null){

          setState(() {
            isLoading = false;
          });
          HelperFunctions.saveUserLoggedInDetails(isLoggedin: true);
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Home()));
        }
      });

      // Perform signup logic here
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
      body:isLoading ?Container(
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ) :  Form(
        key: _formKey,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),
              // Name TextFormField
              TextFormField(
                validator: (val) {
                  return (val == null || val.isEmpty) ? "Enter Name" : null;
                },
                decoration: const InputDecoration(
                  hintText: "Name",
                ),
                onChanged: (val) {
                  name = val;
                },
              ),
              const SizedBox(height: 6),
              // Email TextFormField
              TextFormField(
                validator: (val) {
                  return (val == null || val.isEmpty) ? "Enter Correct email" : null;
                },
                decoration: const InputDecoration(
                  hintText: "Email",
                ),
                onChanged: (val) {
                  email = val;
                },
              ),
              const SizedBox(height: 6),
              // Password TextFormField
              TextFormField(
                obscureText: true,
                validator: (val) {
                  return (val == null || val.isEmpty) ? "Enter password" : null;
                },
                decoration: const InputDecoration(
                  hintText: "Password",
                ),
                onChanged: (val) {
                  password = val;
                },
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  signUp();
                },
                child: blueButton(
                        context: context,
                        label: "Sign Up"
                    
                        )),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(fontSize: 15),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Signin()),
                      );
                    },
                    child: const Text(
                      "Sign In ",
                      style: TextStyle(
                        fontSize: 15,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
             const SizedBox(height: 18)
            ],
          
            
          ),
        ),
      ),
    );
  }
}
