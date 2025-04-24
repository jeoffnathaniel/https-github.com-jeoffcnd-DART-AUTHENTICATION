import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_app/models/model_expenseEntry.dart';
import 'package:my_app/providers/provider_mood.dart';
import 'package:provider/provider.dart';

class ExpenseModal extends StatelessWidget {
  final String type;
  final Expense? item;
  final String? index;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String? _selectedCategory;

  final List<String> _categories = [
    'Bills', 'Transportation', 'Food', 'Utilities', 'Health', 'Entertainment', 'Miscellaneous'
  ];

  ExpenseModal({super.key, required this.type, this.item, this.index}) {
    if (item != null) {
      _nameController.text = item!.name;
      _descriptionController.text = item!.description;
      _selectedCategory = item!.category;
      _amountController.text = item!.amount.toString();
    }
  }

  Text _buildTitle() {
    switch (type) {
      case 'Add':
        return const Text("Add new expense");
      case 'Edit':
        return const Text("Edit expense");
      case 'Delete':
        return const Text("Delete expense");
      default:
        return const Text("");
    }
  }

  Widget _buildContent(BuildContext context) {
    if (type == 'Delete') {
      return Text("Are you sure you want to delete '${item!.name}'?");
    }

    return StatefulBuilder(
      builder: (context, setState) {
        return Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _textField("Name", _nameController),
              const SizedBox(height: 10),
              _textField("Description", _descriptionController),
              const SizedBox(height: 10),
              _amountField("Amount", _amountController),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),
                items:  ['Bills', 'Transportation', 'Food', 'Utilities', 'Health', 'Entertainment', 'Miscellaneous']
                
                    .map((category) =>
                        DropdownMenuItem(value: category, child: Text(category)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                validator: (val) =>
                    val == null || val.isEmpty ? "Category is required" : null,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _textField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) =>
          value == null || value.isEmpty ? "$label is required" : null,
    );
  }

  Widget _amountField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "$label is required";
        }
        final valueAmount = double.tryParse(value);
        if (valueAmount == null) {
          return "$label must be a number";
        }
        if (valueAmount <= 0) {
          return "$label must be greater than 0";
        }
        return null;
      },
    );
  }

  TextButton _dialogAction(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid; // Get the current user ID

    return TextButton(
      onPressed: () {
        final provider = context.read<ExpenseProvider>();
        // final provider = context.watch<ExpenseProvider>();

        if (type == 'Delete') {
          provider.deleteExpenseEntry(index!);
          Navigator.of(context).pop();
          return;
        }

        if (_formKey.currentState?.validate() ?? false) {
          final newExpense = Expense(
            name: _nameController.text,
            description: _descriptionController.text,
            amount: double.parse(_amountController.text),
            category: _selectedCategory!,
             userId: userId,
          );

          if (type == 'Add') {
            provider.addExpenseEntry(newExpense);
          } else if (type == 'Edit') {
            provider.editExpenseEntry(index!, newExpense);
          }

          Navigator.of(context).pop();
        }
      },
      child: Text(type),
      style: TextButton.styleFrom(
        textStyle: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: _buildTitle(),
      content: _buildContent(context),
      actions: [
        _dialogAction(context),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
          style: TextButton.styleFrom(
            textStyle: Theme.of(context).textTheme.labelLarge,
          ),
        ),
      ],
    );
  }
}
