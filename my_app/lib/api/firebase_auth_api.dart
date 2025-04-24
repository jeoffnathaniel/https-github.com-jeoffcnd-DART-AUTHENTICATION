import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthAPI {
  FirebaseAuth auth = FirebaseAuth.instance;

  User? getUser() {
    return auth.currentUser;
  }

  Future<void> signIn(String email, String password) async {
    // await kasi async
    // kailangan ibalot s atry-catch block

    try {
      var credentials = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      print(credentials);
    } on FirebaseException catch (e) {
      if (e.code == "invalid-credential") {
        print("wrong email or password");
      } else {
        print("Something went wrong :((");
        print(e.code);
      }
    }
  }

  Future<void> signOut() async {
    // await kasi async
    await auth.signOut();
  }

  Future<void> signUp(String email, String password) async {
    // need gawa na may checker for both email and password

    try {
      var credentials = auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      print(credentials);
    } 
    
    on FirebaseException catch (e) {

        // search mo sa google ung firebase authetication codes for the authentication codes
      if (e.code == "weak-password") {
        print("Your password is weak");
      }

      if (e.code == "email-already-exists") {
        print("Your memory is weak");
      } 
      
      else {
        print("something went wrong");
        print(e.code);
      }
      
    }
  }
}
