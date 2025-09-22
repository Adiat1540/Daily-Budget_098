
import 'package:supabase_flutter/supabase_flutter.dart';

class ExpenseService {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> fetchExpenses(User user) async {
    final response = await supabase
        .from('expenses')
        .select()
        .eq('user_id', user.id);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> addExpense(User user, String title, int amount) async {
    await supabase.from('expenses').insert({
      'user_id': user.id,
      'title': title,
      'amount': amount,
    });
  }

  Future<void> deleteExpense(User user, int id) async {
    await supabase.from('expenses')
        .delete()
        .eq('id', id)
        .eq('user_id', user.id);
  }
}
