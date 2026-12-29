import '../models/expense.dart';

class ExpenseRepository {
  final double budget = 10000;
  final String name = "Eyosiyas";

  final List<Expense> _expenses = [
    Expense(id:'1', name: "Food", amount: 140, category: 'Necessity'),
    Expense(id:'2', name: "Gas", amount: 100, description: 'I filled gas at Mexixo gas station', category: 'Transportation'),
    Expense(id:'3', name: "Cinema", amount: 200, category: 'Entertainment'),
    Expense(id:'4', name: "Clothes", amount: 200, category: 'Necessity'),
    Expense(id:'5', name: "Travel", amount: 80, category: 'Entertainment'),
  ];

  int _nextId = 6;
 
  Future<List<Expense>> getExpenses([String filter='']) async {
    if(filter.isEmpty){
      return List.unmodifiable(_expenses);
    }
    await Future.delayed(const Duration(seconds: 3));
    return List.unmodifiable(_expenses.where((expense) => expense.category == filter));
  }

  Expense? findById(String id){
    for(final expense in _expenses){
      if(expense.id == id) return expense;
    }
    return null;
  }

  void addExpense({required String name, required int amount, String description='', String category=''}){
    _expenses.add(Expense(id: '${_nextId++}', name: name, amount: amount, description: description, category: category));
  }
  
  void updateExpense(String id, {String? name, int? amount, String? description, String? category}){
    final expense = findById(id);
    if(expense == null) return;
    if(name != null) expense.name = name;
    if(description != null) expense.description = description;
    if(category != null) expense.category = category;
    if(amount != null) expense.amount = amount;
  }

  void deleteTask(String id) => _expenses.removeWhere((task) => task.id == id);

  double totalExpenses(){
    final totalExpense = _expenses.fold<double>(
      0.00,
      (total, expense) => total + (expense.amount)
    );
    return totalExpense;
  }

  double remainingBudget(){
    final remaining = budget - totalExpenses();
    return remaining;
  }

  double average(){
    if(_expenses.isEmpty) return 0.0;

    return totalExpenses() / _expenses.length;
  }

  Expense? maximumExpense(){
    var max = 0;
    Expense? maximumExpense;

    for (final expense in _expenses){
      final amount = expense.amount;
      if(amount > max){
        max = amount;
        maximumExpense = expense;
      }
    }

    return maximumExpense;
  }

  bool overOrUnderBudget(){
    final remaining = remainingBudget();
    if(remaining < 0){
      return true;
    }
    return false;
  }
}