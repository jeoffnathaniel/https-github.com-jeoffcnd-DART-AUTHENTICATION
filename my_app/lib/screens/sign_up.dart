import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:provider/provider.dart';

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
            // EMAIL FIELD
            _createTextField((value) {
              email = value;
            }, "Email"),
            // PASSWORD FIELD
            _createTextField((value) {
              password = value;
            }, "Password"),
            // CONFIRM PASSWORD FIELD
            _createTextField((value) {
              confirmPassword = value;
            }, "Confirm Password"),
            // SIGN IP BUTTON
            _createCreateAccountButton(context),
          ],
        ),
      ),
    );
  }

  Widget _createTextField(Function(String) onChanged, String label) {
    return TextFormField(
      decoration: InputDecoration(label: Text(label)),
      onChanged: onChanged,
      initialValue: "",
    );
  }

  Widget _createCreateAccountButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        if (email == "" || password == "") {
          print("all fields are required");
        } else if (password != confirmPassword) {
          print("passwords must matched");
        } else if (password == confirmPassword) {
          await context.read<AuthProvider>().signUp(email, password);
          // kailangan atin lumipat ng route kasi nasa sign up route tayo, hindi nila tayo ipupunta automatically sa page
          Navigator.pushNamed(context, "/");
        } else {
          print("something went wrong");
        }
      },
      child: const Text("Sign In"),
    );
  }
}
