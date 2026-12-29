import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SummaryScreen extends ConsumerWidget {
    const SummaryScreen({super.key});

    @override
    Widget build(BuildContext context, WidgetRef ref) {
        final budget = ref.watch(budgetProvider);
        final totalExpense = ref.watch(totalExpenseProvider);
        final remainingBudget = ref.watch(remainingBudgetProvider);
        final average = ref.watch(averageProvider);
        final maximumExpense = ref.watch(maximumExpenseProvider);

        return Scaffold(
            appBar: AppBar(
                title: Text('Summary'),
            ),
            body: Container(
                child: Column(
                    children: [
                        ListTile(
                            title: Text('Budget'),
                            trailing: Text('$budget'),
                        ),
                        ListTile(
                            title: Text('Total Expenses'),
                            trailing: Text(totalExpense.value?.toString() ?? '0.00'),
                        ),
                        ListTile(
                            title: Text('Budget Remaining'),
                            trailing: Text(remainingBudget.value?.toString() ?? '0.00'),
                        ),
                        ListTile(
                            title: Text('Average'),
                            trailing: Text(average.value?.toStringAsFixed(2) ?? '0.00'),
                        ),
                        ListTile(
                            title: const Text('Maximum Expenses'),
                            subtitle: maximumExpense.when(
                                data: (items) => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                    for (final item in items)
                                        Row(
                                            children: [
                                            Expanded(child: Text(item.name)),
                                            Text('${item.amount}'),
                                            ],
                                    ),
                                ],
                                ),
                                loading: () => const CircularProgressIndicator(),
                                error: (error, stack) => Text('Error: $error'),
                            ),
                        ),
                    ],
                ),
            )
        );
    }
}