import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

class ExpenseListPage extends StatelessWidget {
  const ExpenseListPage({super.key});

  Future<List<Map<String, dynamic>>> _fetchExpenses() async {
    final response = await supabase.from('expenses').select().order('created_at', ascending: false);
    
    return List<Map<String, dynamic>>.from(response as List);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expenses")),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _fetchExpenses(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          final expenses = snapshot.data ?? [];
          if (expenses.isEmpty) return const Center(child: Text("No expenses added yet."));
          return ListView.builder(
            itemCount: expenses.length,
            itemBuilder: (context, index) {
              final expense = expenses[index];
              return ListTile(
                title: Text(expense['title']),
                trailing: Text("\$${expense['amount']}"),
                subtitle: Text(expense['created_at'].toString()),
              );
            },
          );
        },
      ),
    );
  }
}
