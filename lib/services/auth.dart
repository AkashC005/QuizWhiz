import 'package:firebase_auth/firebase_auth.dart';


class CustomUser {
  final String userId;

  CustomUser({required this.userId});
}
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Convert Firebase User to Custom User
  CustomUser? _userFromFirebaseUser(User? user) {
    return user != null ? CustomUser(userId: user.uid) : null;
  }

  // Sign in with Email and Password
  Future<CustomUser?> signInEmailAndPass(String email, String password) async {
    try {
      UserCredential authResult = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _userFromFirebaseUser(authResult.user);
    } catch (e) {
      print(e.toString());
      return null; // Return null on error
    }
  }

  // Sign up with Email and Password
  Future<CustomUser?> signUpwithEmailAndPassword(String email, String password) async {
    try {
      UserCredential authResult = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _userFromFirebaseUser(authResult.user);
    } catch (e) {
      print(e.toString());
      return null; // Return null on error
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      print(e.toString());
    }
  }
}
