import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          
          const DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 38, 164, 255)),
            child: Text(
              "Expense Tracker",
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Manage expense"), 
            onTap: () {
              User? user = FirebaseAuth.instance.currentUser;
              if (user == null) {
               // if wala pa user, edi sa homepage ka muna
                Navigator.pop(context);
                Navigator.pushNamed(context, '/');
              } else {
                // if logged in, punta ka sa 
                Navigator.pop(context);
                Navigator.pushNamed(context, '/addexpenses');
              }
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.list), 
            title: const Text("Expenses"), 
            onTap: () {
              User? user = FirebaseAuth.instance.currentUser;
              if (user == null) {
               // if hindi pa logged in punta ka sa sign up
                Navigator.pop(context);
                Navigator.pushNamed(context, '/');
              } else {
                // If logged in, navigate to View Expenses page
                Navigator.pop(context);
                Navigator.pushNamed(context, '/view');
              }
            },
          ),
        ],
      ),
    );
  }
}
