import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/expense_repository.dart';
import '../../data/models/expense.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});


class ExpenseNotifier extends AsyncNotifier<List<Expense>>{
    @override
    Future<List<Expense>> build(){
        final repository = ref.watch(expenseRepositoryProvider);

        return repository.getExpenses();
    }

    Future<void> addExpense({required String name, required int amount, String description='', String category=''}) async {
        final repository = ref.read(expenseRepositoryProvider);
        repository.addExpense(name: name, amount: amount, description: description, category: category);

        state = AsyncData(await repository.getExpenses());
    }

    Future<void> updateExpense(String id, {String? name, int? amount, String? description, String? category}) async {
        final repository = ref.read(expenseRepositoryProvider);
        repository.updateExpense(id, name: name, amount: amount, description: description, category: category);

        state = AsyncData(await repository.getExpenses());
    }

    Future<void> deleteExpense(String id) async {
        final repository = ref.read(expenseRepositoryProvider);
        repository.deleteTask(id);

        state = AsyncData(await repository.getExpenses());
        ref.read(expenseDeleteMessageProvider.notifier).increment();
    }
}

final expensesProvider = AsyncNotifierProvider<ExpenseNotifier, List<Expense>>(
    ExpenseNotifier.new
);

final filteredExpensesProvider =
    Provider.family<AsyncValue<List<Expense>>, String>((ref, category) {
  final expenses = ref.watch(expensesProvider);

  return expenses.whenData((items) {
    if (category.isEmpty) return items;

    return items
        .where((expense) => expense.category == category)
        .toList();
  });
});

final categoryFilterProvider =
    NotifierProvider<CategoryFilterNotifier, String>(
  CategoryFilterNotifier.new,
);

class CategoryFilterNotifier extends Notifier<String> {
  @override
  String build() => ''; // All expenses by default

  void setFilter(String category) {
    state = category;
  }
}

final totalExpenseProvider = Provider<AsyncValue<double>>((ref){
    final expenses = ref.watch(expensesProvider);

    return expenses.whenData((items){
    return items.fold<double>(
        0,
        (total, expense) => total + expense.amount
    );
    });
});

final remainingBudgetProvider = Provider<AsyncValue<double>>((ref){
    final repository = ref.watch(expenseRepositoryProvider);
    final total = ref.watch(totalExpenseProvider);

    return total.whenData((amount) => repository.budget - amount);
});

final averageProvider = Provider<AsyncValue<double>>((ref) {
    final expenses = ref.watch(expensesProvider);

    return expenses.whenData((items) {
        if (items.isEmpty) return 0.0;

        final amount = items.fold<double>(
        0,
        (sum, expense) => sum + expense.amount,
        );

        return amount / items.length;
    });
});

final maximumExpenseProvider = Provider<AsyncValue<List<Expense>>>((ref){
    final expenses = ref.watch(expensesProvider);

    return expenses.whenData((items){
        if(items.isEmpty) return <Expense>[];

        final maxExpense = items.reduce((a, b) => a.amount > b.amount ? a : b);

        return items.where((expense) => expense.amount == maxExpense.amount).toList();
    });
});

final expenseByIdProvider = Provider.family<AsyncValue<Expense?>, String>((ref, id){
    final expenses = ref.watch(expensesProvider);

    return expenses.whenData((items){
        
        for(final item in items){
        if(item.id == id) return item;
        }

    return null;      
    });
});


class DeleteNotifier extends Notifier<int>{
    @override
    int build() => 0;

    void increment() => state++;
}

final expenseDeleteMessageProvider = NotifierProvider<DeleteNotifier, int>(
    DeleteNotifier.new
);


final budgetProvider = Provider<double>((ref){
    return ref.watch(expenseRepositoryProvider).budget;
});