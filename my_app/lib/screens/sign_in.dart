
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart' as custom_auth;


import 'package:provider/provider.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final formKey = GlobalKey<FormState>();
  String email = "";
  String password = "";
  String? passwordError;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.blue,
      ),
      body: _createBody(context),
    );
  }

  Widget _createBody(BuildContext context) {
    return Form(
      key: formKey,
      child: Center(
        child: Column(
          children: [
            _createTextField(
              (value) {
                email = value;
              },
              "Email",
              email: true,
            ),
            const SizedBox(height: 10),
            _createTextField(
              (value) {
                password = value;
              },
              "Password",
              required: true,
            ),
            if (passwordError != null)
            
              Text(
                passwordError!,
                
              ),
            const SizedBox(height: 10),
            _createSignInButton(context),
            _createSignUpButton()
          ],
        ),
      ),
    );
  }

  Widget _createTextField(
    Function(String) onChanged,
    String label, {
    bool required = false,
    bool email = false,
    bool password = false,
  })  // for required, email, password 
  {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      onChanged: onChanged,
      validator: (value) {
        if (required && (value == null || value.isEmpty)) {
          // if empty
          return '$label is required';
        }

        if (email) {
          // if ito specifically ung wala
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }
        }

        if (password) {
          // if pw specifcally ung wala
          if (value == null || value.isEmpty) {
            return 'Password is required';
          }
        }


        return null; // No errors
      },
    );
  }

 Widget _createSignInButton(BuildContext context) {
  return ElevatedButton(
    onPressed: () async {
      if (formKey.currentState!.validate()) {
        setState(() {
          passwordError = null; 
        });

        try {
          // import ung custom made na authetication to use sign in
          await context.read<custom_auth.AuthProvider>().signIn(email, password);

          
          // if may user, call addexpenses
          if (context.read<custom_auth.AuthProvider>().user != null) {
            Navigator.pushNamed(context, '/addexpenses');
          } else {
            setState(() {
              // if wala ito sabihin mo sa app
              passwordError = "Incorrect or email is not existing";
            });
          }


        } on firebase_auth.FirebaseAuthException catch (e) {
          // hindi napasok haaajaahah
          setState(() {
            if (e.code == "user-not-found") {
              passwordError = "The email is not registered.";
            } else if (e.code == "wrong-password") {
              passwordError = "Incorrect password.";
            } 
            
          });
        } 
        
      }
    },
    child: const Text("Sign In"),
  );
}

  Widget _createSignUpButton() {
    return OutlinedButton(
      onPressed: () {
        
        Navigator.pushNamed(context, '/signUp');
      },
      child: const Text("Sign Up"),
    );
  }
}
