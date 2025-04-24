import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_app/drawer.dart';
import 'package:my_app/model/model_expenseEntry.dart';
import 'package:my_app/provider/provider_mood.dart';
import 'package:my_app/screen/modal_expenses.dart';
import 'package:provider/provider.dart';

class ManageExpensesPage extends StatefulWidget {
  const ManageExpensesPage({super.key});

  @override
  State<ManageExpensesPage> createState() => _ManageExpensesPageState();
}

class _ManageExpensesPageState extends State<ManageExpensesPage> {
  @override
  Widget build(BuildContext context) {
    // Stream<QuerySnapshot> expensesStream = context.watch<ExpenseProvider>().expenses;
    final expensesStream = context.watch<ExpenseProvider>().expenses;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Expenses"),
      ),
      drawer: const AppDrawer(),

      body: StreamBuilder(
        stream: expensesStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error encountered! ${snapshot.error}"));
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No Expenses Found"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final doc = snapshot.data!.docs[index];
              final expense = Expense.fromJson(doc.data() as Map<String, dynamic>);
              final docId = doc.id;

              expense.id = docId;

              return Dismissible(
                key: Key(docId),
                onDismissed: (direction) {
                  context.read<ExpenseProvider>().deleteExpenseEntry(docId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${expense.name} dismissed')),
                  );
                },
                background: Container(
                  color: Colors.red,
                  child: const Icon(Icons.delete),
                ),
                child: ListTile(
                  title: Text(expense.name),
                  subtitle: Text('${expense.category} - ₱${expense.amount.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => ExpenseModal(
                              type: 'Edit',
                              item: expense,
                              index: docId,
                            ),
                          );
                        },
                        icon: const Icon(Icons.create_outlined),
                      ),
                      IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => ExpenseModal(
                              type: 'Delete',
                              item: expense,
                              index: docId,
                            ),
                          );
                        },
                        icon: const Icon(Icons.delete_outlined),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => ExpenseModal(type: 'Add'),
          );
        },
        child: const Icon(Icons.add_outlined),
      ),
    );
  }
}
