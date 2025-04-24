import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:my_app/screens/sign_in.dart';
import 'package:my_app/screens/todo_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    

    var user = context.watch<AuthProvider>().user; // make sure na tama ung nilagay na pag import kasi possible na from firebase, mali ung lalabas kasi wala ka namang code doon ng .user


    
    // condition true false
    return user==null ? const SignIn() : const TodoPage();

    // TODO #2 Code: Replace below with conditional rendering. Use a flag as a placeholder
    return TodoPage();
  }
}
