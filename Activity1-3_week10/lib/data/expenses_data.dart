import '../model/expense.dart';

List<Expense> expenses = [
  Expense(
    title: 'Flutter Course',
    amount: 19.99,
    date: DateTime.now(),
    category: ExpenseType.work,
  ),
  Expense(
    
    title: 'Cinema',
    amount: 15.69,
    date: DateTime.now(),
    category: ExpenseType.leisure,
  ),
  Expense(
    title: 'Salad',
    amount: 15.69,
    date: DateTime.now(),
    category: ExpenseType.food,
  ),
  Expense(
    title: 'Guitar',
    amount: 22.69,
    date: DateTime.now(),
    category: ExpenseType.leisure,
  ),
];
