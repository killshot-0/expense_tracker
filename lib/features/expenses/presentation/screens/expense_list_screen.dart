import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../widgets/expense_tile.dart';
import '../widgets/filter_button.dart';
import '../../data/models/expense.dart';

class ExpenseList extends ConsumerStatefulWidget {
    const ExpenseList({super.key});

    @override
    ConsumerState<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends ConsumerState<ExpenseList> {

    Future<void> _openEditScreen(String id) async {
        await context.push('/expenses/$id/edit');
    }

    Future<void> _openAddScreen() async {
        await context.push('/expenses/add');
    }

    Future<void> _confirmDelete(Expense expense) async {
        final confirm = await showDialog<bool>(
            context: context, 
            builder: (context) => AlertDialog(
                title: Text('Delete Expense?'),
                content: Text('Delete Expense?'),
                actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false), 
                        child: const Text('Cancel')
                    ),
                    FilledButton(
                        onPressed: () => Navigator.pop(context, true), 
                        child: const Text('Delete')
                    ),
                ],
            )
        );

        if(confirm != true || !mounted) return;

        ref.read(expensesProvider.notifier).deleteExpense(expense.id);
    }

    @override
    Widget build(BuildContext context) {
        final filter = ref.watch(categoryFilterProvider);
        final expenses = ref.watch(filteredExpensesProvider(filter));
        ref.listen(expenseDeleteMessageProvider, (previous, next){
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Expense deleted successfully')
                )
            );
        });

        return Scaffold(
            appBar: AppBar(
                title: Text('Expenses'),
            ),

            body: SafeArea(
                child: Column(
                    children: [
                        SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                            ),
                            child: Row(
                                children: [
                                    Text('Filter:'),
                                    const SizedBox(width: 8),
                                    FilterButton(label: 'All', category: ''),
                                    const SizedBox(width: 8),
                                    FilterButton(label: 'Transportation', category: 'Transportation'),
                                    const SizedBox(width: 8),
                                    FilterButton(label: 'Necessity', category: 'Necessity'),
                                    const SizedBox(width: 8),
                                    FilterButton(label: 'Entertainment', category: 'Entertainment'),
                                ],
                            ),
                        ),
                        Expanded(
                            child: expenses.when(
                                data: (items) =>Stack(
                                    children: [
                                        Positioned.fill(
                                            child: items.isEmpty
                                            ? Center(
                                                child: Text(
                                                'No Expenses Yet',
                                                style: Theme.of(context).textTheme.bodyLarge,
                                                ),
                                            )
                                            : ListView.builder(
                                                padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                                                itemCount: items.length,
                                                itemBuilder: (context, index) {
                                                    final expense  = items[index];
                                                    return ExpenseTile(
                                                        key: ValueKey(expense .id),
                                                        expense : expense,  
                                                        onEdit: () => _openEditScreen(expense.id), 
                                                        onDelete: () => _confirmDelete(expense),
                                                    );
                                                },
                                            )
                                        ),

                                        Align(
                                            alignment: items.isEmpty
                                                ? const Alignment(0, 0.25)
                                                : Alignment.bottomRight,
                                            child: Padding(
                                                padding: EdgeInsets.all(items.isEmpty ? 0 : 16),
                                                child: DecoratedBox(
                                                    decoration: const ShapeDecoration(
                                                        shape: RoundedSuperellipseBorder(
                                                            borderRadius: BorderRadius.all(Radius.circular(16)),
                                                        ),
                                                        shadows: [
                                                            BoxShadow(
                                                                color: Color.fromARGB(255, 42, 86, 124),
                                                                blurRadius: 3,
                                                                spreadRadius: 1,
                                                                offset: Offset(-1, -1),
                                                            ),
                                                        ],
                                                    ),
                                                    child: FloatingActionButton(
                                                        onPressed: _openAddScreen,
                                                        backgroundColor: Colors.blue,
                                                        foregroundColor: Colors.white,
                                                        elevation: 0,
                                                        shape: const RoundedSuperellipseBorder(
                                                            borderRadius: BorderRadius.all(Radius.circular(16)),
                                                        ),
                                                        child: const Icon(Icons.add),
                                                    ),
                                                )
                                            ),
                                        ),
                                    ],
                                ),
                                loading: () => const Center(
                                    child: CircularProgressIndicator(),
                                ),
                                error: (error, stackTrace) =>  Center(
                                    child: Text('Error: $error'),
                                ),
                            )
                        )
                    ],
                )
            )
        );
    }
}