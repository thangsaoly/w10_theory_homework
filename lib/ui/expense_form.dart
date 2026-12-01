import 'package:flutter/material.dart';
import 'package:w10_practice/model/expense.dart';
import 'package:w10_practice/model/expense_type.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key, required this.onAdd});

  final void Function(Expense expense) onAdd;

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    final amount = double.tryParse(_amountController.text);
    if (title.isEmpty || amount == null) return;

    widget.onAdd(
      Expense(
        title: title,
        amount: amount,
        date: DateTime.now(),
        category: ExpenseType.FOOD,
      ),
    );
    Navigator.pop(context);
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: const InputDecoration(labelText: "Title"),
          ),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            maxLength: 12,
            decoration: const InputDecoration(labelText: "Amount"),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: _cancel, child: const Text("CANCEL")),
              ElevatedButton(onPressed: _submit, child: const Text("ADD")),
            ],
          ),
        ],
      ),
    );
  }
}
