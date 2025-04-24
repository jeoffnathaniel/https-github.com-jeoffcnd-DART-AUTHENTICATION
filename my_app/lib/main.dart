import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:my_app/providers/provider_mood.dart';
import 'package:my_app/screens/expenses_page.dart';
import 'package:my_app/screens/homepage.dart';
import 'package:my_app/screens/screen_expensesdetails.dart';
import 'package:my_app/screens/sign_up.dart';
import 'package:provider/provider.dart';
import 'package:my_app/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: ((context) => ExpenseProvider())),
        ChangeNotifierProvider(create: ((context) => AuthProvider())),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Homepage(), 
        '/signUp': (context) => const SignUp(),
        '/view': (context) => const ViewExpensesPage(),
        
        '/addexpenses': (context) => const ManageExpensesPage(),
        
      },
    );
  }
}
