import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:my_app/screens/expenses_page.dart';
import 'package:my_app/screens/sign_in.dart'; 
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        var user = authProvider.user;

        
        return user == null ? const SignIn() : const ManageExpensesPage();
      },
    );
  }
}
