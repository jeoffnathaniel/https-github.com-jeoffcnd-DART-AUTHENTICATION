// import 'package:cloud_firestore/cloud_firestore.dart';

// class FirebaseTodoApi {
//   static final db = FirebaseFirestore
//       .instance; // ito ung magiging object natin para maaccess lahat ng ganap ni firebase

//   // pagkuha ng document
//   Stream<QuerySnapshot> getAllTodos() {
//     // parang watch dynamic
//     return db.collection("todos").snapshots();
//     // snapshots is isang function
//   }

//   // edit to do provider

//   Future<String> addTodo(Map<String, dynamic> todo) async {
//     // nag sspawn ng bagong thread para ung main thread mo nag wwork pa rin tapos ung isa mag hihintay ng rereturn

//     // kapag walang irretrn ung async - future void

//     try {
//       await db.collection("todos").add(todo);
//       return "Successfully added todo!";
//     } on FirebaseException catch (e) {
//       return "Failed with error '${e.code}: ${e.message}";
//     }
//   }

//   Future<String> deleteTodo(String? id) async {

//     try {
//       await db.collection("todos").doc(id).delete();
//       return "Successfully deleted todo";
//     } on FirebaseException catch (e) {
//       return "failed with error '${e.code}: ${e.message}";
//     }

//   }
  
// }

// from handout

import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseExpenseApi {
  static final db = FirebaseFirestore.instance;

  
  Stream<QuerySnapshot> getAllExpenses(String id) {
  return db
      .collection("expenses")
      // presents matched user id details for sa bawat expenses 
      .where('userId', isEqualTo: id)
      .snapshots();
}

  
  Future<String> addExpense(Map<String, dynamic> expense) async {
    try {
      await db.collection("expenses").add(expense);
      return "Successfully added expense!";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}': ${e.message}";
    }
  }

  
  Future<String> deleteExpense(String? id) async {
    try {
      await db.collection("expenses").doc(id).delete();
      return "Successfully deleted expense.";
    } on FirebaseException catch (e) {
      return "Failed with error '${e.code}': ${e.message}";
    }
  }


  Future<String> updateExpense(String id, Map<String, dynamic> updatedExpense) async {
    // get each id to update specific entry or expense
    try {
      await db.collection("expenses").doc(id).update(updatedExpense);
      return "Successfully updated expense";
    } catch (e) {
      return "Failed to update expense: $e";
    }
  }
  
 
}
