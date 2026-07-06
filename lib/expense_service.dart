// Talks to the small Node/Express practice backend.
// Same pattern as TransactionsService in the main BudgetWise project,
// just simplified since this app has no auth or user scoping.

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'expense_model.dart';

class ExpenseService {
  // Use 10.0.2.2 on the Android emulator, localhost on web/desktop.
  static const String _baseUrl = 'http://localhost:3001/expenses';

  final http.Client _client;

  ExpenseService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Expense>> findAll() async {
    final response = await _client.get(Uri.parse(_baseUrl));

    if (response.statusCode != 200) {
      throw Exception('Failed to load expenses: ${response.statusCode}');
    }

    final jsonList = jsonDecode(response.body) as List<dynamic>;
    return jsonList
        .map((item) => Expense.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Expense> create(Expense expense) async {
    final response = await _client.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(expense.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create expense: ${response.statusCode}');
    }

    return Expense.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> remove(String id) async {
    final response = await _client.delete(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode != 200) {
      throw Exception('Failed to delete expense: ${response.statusCode}');
    }
  }
}
