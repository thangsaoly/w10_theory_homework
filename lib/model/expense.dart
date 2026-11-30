import 'package:uuid/uuid.dart';
import 'package:w10_practice/model/expense_type.dart';

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType category;

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = Uuid().v4();

  @override
  String toString() {
    return "$title $amount $date $category";
  }
}
