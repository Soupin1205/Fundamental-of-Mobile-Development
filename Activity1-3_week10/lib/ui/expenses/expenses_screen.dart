import 'package:flutter/material.dart';
import 'package:week10/model/expense.dart';
import '../../data/expenses_data.dart';
import 'package:intl/intl.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({
    super.key,
    required this.expense,
  });

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: ListTile(
          leading: Icon(getCategoryIcon()),
          title: Text(expense.title),
          subtitle: Text(
            DateFormat('dd/MM/yyyy').format(expense.date)
          ),
          trailing: Text(
            '\$${expense.amount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  IconData getCategoryIcon() {
    if (expense.category == ExpenseType.food) {
      return Icons.restaurant;
    } else if (expense.category == ExpenseType.travel) {
      return Icons.directions_car;
    } else if (expense.category == ExpenseType.leisure) {
      return Icons.movie;
    } else {
      return Icons.work;
    }
  }
}

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  List<Expense> allExpenses = expenses;
  void onAdd(){

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
        actions: [
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: allExpenses.length,
          itemBuilder: (context, index) {
            return ExpenseCard(
              expense: allExpenses[index],
            );
          },
        ),
      ),
    );
  }
}
