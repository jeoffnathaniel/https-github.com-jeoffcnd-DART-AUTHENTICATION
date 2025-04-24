import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthAPI {
  final FirebaseAuth auth = FirebaseAuth.instance;

  User? getUser() {
    return auth.currentUser;
  }

  Future<void> signIn(String email, String password) async {
    try {
      if (password.length < 6) {
        print("Password must be at least 6 characters long.");
        return;
      }

      // Attempt sign-in
      await auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseException catch (e) {
      // Handle authentication exceptions
      if (e.code == "user-not-found") {
        print("No user found");
      } else if (e.code == "wrong-password") {
        print("Wrong password");
      } else {
        print("Something went wrong");
      }
    }
  }

  Future<void> signOut() async {
    try {
      await auth.signOut();
      print("User signed out.");
    } catch (e) {
      print("Error during sign out");
    }
  }

  Future<void> signUp(String email, String password) async {
    try {
      if (password.length < 6) {
        print("Password must be at least 6 characters long.");
        return;
      }

      // Create user with email and password
      await auth.createUserWithEmailAndPassword(email: email, password: password);
      print("User signed up successfully.");
    } on FirebaseException catch (e) {
      // Handle Firebase-specific errors
      if (e.code == "weak-password") {
        print("Your password is too weak.");
      } else if (e.code == "email-already-in-use") {
        print("An account already exists for that email.");
      } else if (e.code == "invalid-email") {
        print("The email address is invalid.");
      } else {
        print("Something went wrong during sign-up. Error: ${e.code}");
      }
    }
  }
}
