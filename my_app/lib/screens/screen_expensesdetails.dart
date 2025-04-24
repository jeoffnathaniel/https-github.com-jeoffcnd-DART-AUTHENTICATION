  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:flutter/material.dart';
  import 'package:my_app/drawer.dart';
  import 'package:my_app/model/model_expenseEntry.dart';
  import 'package:my_app/provider/provider_mood.dart';
  import 'package:provider/provider.dart';

  class ViewExpensesPage extends StatelessWidget {
    const ViewExpensesPage({super.key});

    @override
    Widget build(BuildContext context) {
      final expensesStream = context.watch<ExpenseProvider>().expenses;

    
      return Scaffold(
        appBar: AppBar(title: const Text("All Expense Details")),
        drawer: const AppDrawer(),

        body: StreamBuilder<QuerySnapshot>(
          stream: expensesStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            } 
            
            else if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } 
            
            else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No Expenses Found"));
            }

            return ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final doc = snapshot.data!.docs[index];
                final expense = Expense.fromJson(doc.data() as Map<String, dynamic>);
                expense.id = doc.id;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(expense.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("₱${expense.amount.toStringAsFixed(2)}"),
                        Text("Category: ${expense.category}"),
                        Text("Description: ${expense.description}"),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
    }
  }
