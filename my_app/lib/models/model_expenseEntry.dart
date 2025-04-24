import 'dart:convert';

class Expense {
  String? id;
  final String name;
  final String description;
  final String category;
  final double amount;
  final String? userId; 

  Expense({
    this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.amount,
    this.userId,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      category: json['category'],
      amount: (json['amount'] as num).toDouble(),
      userId: json['userId'],
    );
  }

  static List<Expense> fromJsonArray(String jsonData) {
    final Iterable<dynamic> data = jsonDecode(jsonData);
    return data.map<Expense>((dynamic d) => Expense.fromJson(d)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'amount': amount,
       'userId': userId, 
    };

  }
}
