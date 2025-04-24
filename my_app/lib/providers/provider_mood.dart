import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_app/api/firebase_expense_api.dart';
import 'package:my_app/models/model_expenseEntry.dart';


class ExpenseProvider with ChangeNotifier {

    FirebaseExpenseApi firebaseService = FirebaseExpenseApi();

  
   Stream<QuerySnapshot> get expenses {
    
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null){
      return const Stream.empty();
    } 


    return firebaseService.getAllExpenses(uid);
  }



  void fetchExpenses() {
    final userid = FirebaseAuth.instance.currentUser?.uid;

    
    firebaseService =
        FirebaseExpenseApi(); // // hindi gawagwa na name ung firebase service, convention siya
    notifyListeners();
  }

  void addExpenseEntry(Expense entry) {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid != null) {
    // if hindi null user id
    final perexpenseid = Expense(
      id: entry.id,
      name: entry.name,
      description: entry.description,
      category: entry.category,
      amount: entry.amount,
      userId: uid, // Pass the userId here
    );
    
    firebaseService.addExpense(perexpenseid.toJson());
    notifyListeners();
  }
}


  void deleteExpenseEntry(String id) {
    firebaseService.deleteExpense(id);
    notifyListeners();
  }

  void editExpenseEntry(String id, Expense updatedEntry) {
    firebaseService.updateExpense(id, updatedEntry.toJson());
    notifyListeners();
  }

  void toggleStatus(Expense entry, bool status) {
    notifyListeners();
  }
}
