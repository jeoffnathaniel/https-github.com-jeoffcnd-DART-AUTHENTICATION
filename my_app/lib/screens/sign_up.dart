import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/screens/expenses_page.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final formkey = GlobalKey<FormState>();
  String email = "";
  String password = "";
  String confirmPassword = "";

  String? firstname;
  String? lastname;

  String? passworddifferent; // Added for displaying password mismatch message

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(foregroundColor: Colors.blue),
      body: _createBody(),
    );
  }

  Widget _createBody() {
    return Form(
      key: formkey,
      child: Center(
        child: Column(
          children: [
            _createTextField(
              // input name
              (value) {
                firstname = value;
              },
              "First name",
              required: true,
            ),
            const SizedBox(height: 10),
            _createTextField(
              (value) {
                lastname = value;
              },
              // input last name
              "Last name",
              required: true,
            ),
            const SizedBox(height: 10),
            _createTextField(
              (value) {
                email = value;
              },
              // input email
              "Email",
              email: true,
            ),
            const SizedBox(height: 10),
            _createTextField(
              (value) {
                password = value;
              },
              // input pw
              "Password",
              correctpw: true,
            ),
            const SizedBox(height: 10),
            _createTextField(
              (value) {
                confirmPassword = value;
              },
              // check if tama later
              "Confirm Password",
            ),
            if (passworddifferent != null)
              Text(passworddifferent!, style: TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            _createCreateAccountButton(context),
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
    bool correctpw = false,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      onChanged: onChanged,
      validator: (value) {
        if (required && (value == null || value.isEmpty)) {
          // same lng din sa sign in conditon
          return '$label is required';
        }

        // checks if valid
        if (email) {
          if (value == null || value.isEmpty) {
            return 'Email is required';
          }

          
          bool okay = false;

          for (int i = 0; i < value.length; i++) {
            var indexcharacter = value[i];
            if (indexcharacter != "@") {
              // if wala kang makita at the speicifc index, proceed with the next one
              continue;
            } else {
              // may nakita ka
              okay = true;
            }
          }
          if (!okay) {
            return 'Invalid email';
          }
        }

        // if tama ba 
        if (correctpw) {
          if (value == null || value.length < 6) {
            return 'Password must be at least 6 characters';
          }

          bool hasUpper = false;
          bool hasLower = false;
          bool hasDigit = false;
          bool hasSpecial = false;

          // https://theasciicode.com.ar
            // https://www.ionos.com/digitalguide/server/know-how/ascii-codes-overview-of-all-characters-on-the-ascii-table/#:~:text=Special%20Characters%20(32–47%20%2F,punctuation%20or%20technical%2C%20mathematical%20characters.
          // https://www.ascii-code.com

          for (int i = 0; i < value.length; i++) {
            int char = value.codeUnitAt(i);

            if (char >= 65 && char <= 90) {
              hasUpper = true;
            } else if (char >= 97 && char <= 122) {
              hasLower = true;
            } else if (char >= 48 && char <= 57) {
              hasDigit = true;
            } else if ((char >= 33 && char <= 47) || 
                (char >= 58 && char <= 64) ||
                (char >= 91 && char <= 96) ||
                (char >= 123 && char <= 126)) {
              hasSpecial = true;
            }
          }

          if (!hasUpper)
            return 'Password must contain at least one uppercase letter';
          if (!hasLower)
            return 'Password must contain at least one lowercase letter';
          if (!hasDigit) return 'Password must contain at least one number';
          if (!hasSpecial)
            return 'Password must contain at least one special character';
        }

        return null;
      },
    );
  }

  Widget _createCreateAccountButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        if (formkey.currentState!.validate()) {
          if (password != confirmPassword) {
            setState(() {
              passworddifferent =
                  "Passwords must match"; // Update error message
            });
            return;
          } else {
            setState(() {
              passworddifferent =
                  null; // Clear error message if passwords match
            });
          }

          try {
            UserCredential userCredential = await FirebaseAuth.instance
                .createUserWithEmailAndPassword(
                  email: email,
                  password: password,
                );

            // Navigate to the Add Expenses page after successful signup
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ManageExpensesPage(),
              ), // Replace with your actual Add Expenses page
            );
          } on FirebaseAuthException catch (e) {
            if (e.code == 'weak-password') {
              print('The password is too weak.');
            } else if (e.code == 'email-already-in-use') {
              print('The account already exists for that email.');
            }
          }
        }
      },
      child: const Text("Sign Up"),
    );
  }
}
