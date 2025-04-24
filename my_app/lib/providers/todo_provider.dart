import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_app/api/firebase_todo_api.dart';
import '../models/todo_model.dart';

class TodoListProvider with ChangeNotifier {
  late FirebaseTodoAPI firebaseService;
  late Stream<QuerySnapshot> _todosStream;

  TodoListProvider() {
    firebaseService = FirebaseTodoAPI();
    fetchTodos();
  }

  // getter
  Stream<QuerySnapshot> get todo => _todosStream;

  // DONE: get all todo items from Firestore
  void fetchTodos() {
    _todosStream = firebaseService.getAllTodos();
    notifyListeners();
  }

  // DONE: add todo item and store it in Firestore
  void addTodo(Todo item) {
    firebaseService.addTodo(item.toJson(item));
    notifyListeners();
  }

  // TODO: edit a todo item and update it in Firestore
  void editTodo(Todo item, String newTitle) {
    notifyListeners();
  }

  // DONE: delete a todo item and update it in Firestore
  void deleteTodo(Todo item) {
    firebaseService.deleteTodo(item.id);
    notifyListeners();
  }

  // TODO: modify a todo status and update it in Firestore
  void toggleStatus(Todo item, bool status) {
    notifyListeners();
  }
}
