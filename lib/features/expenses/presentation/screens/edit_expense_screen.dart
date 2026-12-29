import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../widgets/expense_form.dart';

class EditExpenseScreen extends ConsumerWidget {
    const EditExpenseScreen({super.key, required this.expenseId});

    final String expenseId;

    @override
    Widget build(BuildContext context, WidgetRef ref) {
        final expense = ref.watch(expenseByIdProvider(expenseId));
        final expenses = ref.read(expensesProvider.notifier);

        return Scaffold(
            appBar: AppBar(title: Text('Edit Expense')),
            body: expense.when(
                data: (item){
                    if(item == null){
                        return const Center(child: Text("Expense not found!"));
                    }
                    return ExpenseForm(
                        initialName: item.name,
                        initialamount: item.amount,
                        initialCategory: item.category,
                        initialDescription: item.description,
                        onSubmit: (name, amount, category, description) async {
                            await Future.delayed(const Duration(milliseconds: 600));
                            expenses.updateExpense(item.id, name: name, amount:amount, category: category, description: description);
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Task updated')),
                            );
                            context.pop();
                        },
                    );
                }, 
                loading: () => const Center(
                    child: CircularProgressIndicator(),
                ),
                error: (error, stackTrace) =>  Center(
                    child: Text('Error: $error'),
                ), 
            )
        );
    }
}