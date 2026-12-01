import 'package:flutter/material.dart';
import 'package:w10_practice/model/expense.dart';
import 'package:w10_practice/model/expense_type.dart';
import 'package:w10_practice/ui/expense_form.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _allExpenses = [
    Expense(
      title: "Cinema",
      amount: 15.69,
      date: DateTime.now(),
      category: ExpenseType.LEISURE,
    ),
    Expense(
      title: "Salad",
      amount: 15.69,
      date: DateTime.now(),
      category: ExpenseType.FOOD,
    ),
    Expense(
      title: "Guitar",
      amount: 22.69,
      date: DateTime.now(),
      category: ExpenseType.LEISURE,
    ),
  ];

  void _openExpenseForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => ExpenseForm(onAdd: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    setState(() => _allExpenses.add(expense));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saoly-The-Best Expenses App"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _openExpenseForm,
          ),
        ],
      ),
      body: ListView(
        children:
            _allExpenses.map((expense) => ExpenseCard(expense: expense)).toList(),
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              expense.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(expense.amount.toString()),
          ],
        ),
      ),
    );
  }
}
