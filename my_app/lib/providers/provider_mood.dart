import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_app/api/firebase_expense_api.dart';
import 'package:my_app/models/model_expenseEntry.dart';


class ExpenseProvider with ChangeNotifier {

    FirebaseExpenseApi firebaseService = FirebaseExpenseApi();

  
  Stream<QuerySnapshot> get expenses => firebaseService.getAllExpenses();



  void fetchExpenses() {
    firebaseService =
        FirebaseExpenseApi(); // // hindi gawagwa na name ung firebase service, convention siya
    notifyListeners();
  }

  void addExpenseEntry(Expense entry) {
    firebaseService.addExpense(entry.toJson());
    notifyListeners();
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
