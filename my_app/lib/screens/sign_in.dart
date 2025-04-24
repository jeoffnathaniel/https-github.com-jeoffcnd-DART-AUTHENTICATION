import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_app/providers/auth_provider.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {

  final formkey = GlobalKey<FormState>();
  String email = "";
  String password = "";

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
      key: formkey,
      child: Center(child: Column(children: [
          // EMAIL FIELD
          _createTextField((value) {
            email = value;
          }, "Email"),
          // PASSWORD FIELD
          _createTextField((value) {
            password = value;
          }, "Password"),
          // SIGN IN BUTTON
          _createSignInButton(context),
          _createSignUpButton()
        ]
      )),
    );
  }

  Widget _createTextField(Function(String) onChanged, String label) {
    return TextFormField(
      decoration: InputDecoration(
        label: Text(label)
      ),
      onChanged: onChanged,
      initialValue: "",
    );
  }

  Widget _createSignInButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        await context.read<AuthProvider>().signIn(email, password);
      }, child: const Text("Sign In")
    );
  }

  _createSignUpButton() {
    return OutlinedButton(
      onPressed: () {
        Navigator.pushNamed(context, '/signUp');
      }, child: const Text("Sign UP")
    );
  }
}
