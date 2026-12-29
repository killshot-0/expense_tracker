import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../data/models/expense.dart';

class ExpenseTile extends ConsumerStatefulWidget {
    const ExpenseTile({super.key, required this.expense, required this.onEdit, required this.onDelete});

    final Expense expense;
    final VoidCallback onEdit;
    final VoidCallback onDelete;

    @override
    ConsumerState<ExpenseTile> createState() => _ExpenseTileState();
}

class _ExpenseTileState extends ConsumerState<ExpenseTile>{
    bool _isExpanded = false;

    @override
    Widget build(BuildContext context) {
        final expense = widget.expense;
        final onEdit = widget.onEdit;
        final onDelete = widget.onDelete;

        return Card(
            child: ListTile(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text(expense.name),
                        Text('${expense.amount}'),
                        Text(expense.category),
                        if (_isExpanded && expense.description.isNotEmpty)
                            Text(expense.description),
                    ],
                ),
                trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                        IconButton(
                            onPressed: onEdit, 
                            icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                            onPressed: onDelete, 
                            icon: const Icon(Icons.delete_outline)
                        ),
                    ],
                ),
            ),
        );
    }
}