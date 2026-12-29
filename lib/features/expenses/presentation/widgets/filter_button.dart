import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class FilterButton extends ConsumerWidget {
    const FilterButton({super.key, required this.label, required this.category});

    final String label;
    final String category;

    @override
    Widget build(BuildContext context, WidgetRef ref) {
        final filter = ref.watch(categoryFilterProvider);
        final isSelected = filter == category;
        final colors = Theme.of(context).colorScheme;

        return FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: isSelected 
                    ? colors.primary
                    : colors.secondary,
                foregroundColor: isSelected
                    ? colors.onPrimary
                    : colors.onSecondary
            ),
            onPressed: () {
                ref.read(categoryFilterProvider.notifier)
                    .setFilter(category);
            },
            child: Text(label)
        );
    }
}