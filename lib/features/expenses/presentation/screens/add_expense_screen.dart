import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../widgets/expense_form.dart';


class AddExpenseScreen extends ConsumerWidget{
    const AddExpenseScreen({super.key});

    @override
    Widget build(BuildContext context, WidgetRef ref) {
        final expenses = ref.read(expensesProvider.notifier);
        return Scaffold(
            appBar: AppBar(
                title: const Text('Add New Expense'),
            ),
            body: ExpenseForm(
                onSubmit: (name, amount, category, description)async {
                    expenses.addExpense(name: name, amount: amount, category: category, description: description);
                    if(!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                        content: Text('Expense created'),
                        )
                    );
                    context.pop();
                }
            )
        );
    }
}