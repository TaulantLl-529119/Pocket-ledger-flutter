// A simple model representing one expense entry.
// Kept intentionally minimal compared to the Transaction model in BudgetWise,
// since this app was built to learn the basics first.

class Expense {
  final String? id;
  final String description;
  final double amount;
  final DateTime? createdAt;

  const Expense({
    this.id,
    required this.description,
    required this.amount,
    this.createdAt,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id']?.toString(),
      description: json['description'] as String? ?? '',
      amount: json['amount'] != null
          ? double.tryParse(json['amount'].toString()) ?? 0.0
          : 0.0,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'amount': amount,
    };
  }
}
