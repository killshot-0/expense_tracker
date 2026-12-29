import 'package:expense_tracker/features/expenses/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class ExpenseForm extends ConsumerStatefulWidget {
    const ExpenseForm({super.key, required this.onSubmit, this.initialName='', this.initialDescription='', this.initialCategory='', this.initialamount=0});

    final String? initialName;
    final int? initialamount;
    final String? initialCategory;
    final String? initialDescription;
    final Future<void> Function(String name, int amount, String category, String description) onSubmit;


    @override
    ConsumerState<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends ConsumerState<ExpenseForm> {
    final _formkey = GlobalKey<FormState>();
    late final TextEditingController _nameController;
    late final TextEditingController _amountController;
    late final TextEditingController _categoryController;
    late final TextEditingController _descriptionController;
    bool _isSubmitting = false;

    @override
    void initState() {
        super.initState();
        _nameController = TextEditingController(text: widget.initialName)
        ..addListener(onChange);
        _amountController = TextEditingController(text: widget.initialamount.toString());
        _descriptionController = TextEditingController(text: widget.initialDescription);
        _categoryController = TextEditingController(text: widget.initialCategory);
    }

    @override
    void dispose(){
        _nameController.dispose();
        _amountController.dispose();
        _descriptionController.dispose();
        _categoryController.dispose();

        super.dispose();
    }

    void onChange() => setState(() {});

    bool get _canSubmit => !_isSubmitting && _nameController.text.trim().isNotEmpty;

    Future<void> _submit() async {
        if(_isSubmitting) return;
        if(!_formkey.currentState!.validate()) return;

        setState(() => _isSubmitting = true);
        final remainingBudget = ref.read(remainingBudgetProvider);
        if (int.parse(_amountController.text) > remainingBudget.requireValue) {
            final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                title: const Text('Add Expense?'),
                content: const Text('This expense is over your remaining budget. Add anyway?',),
                actions: [
                    TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel'),
                    ),
                    FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Add'),
                    ),
                ],
                ),
            );

            if (!mounted) return;

            if (confirmed != true) {
                setState(() => _isSubmitting = false);
                return;
            }
        }
        await widget.onSubmit(
            _nameController.text.trim(),
            int.parse(_amountController.text),
            _categoryController.text.trim(),
            _descriptionController.text.trim(),
        );

        if(mounted) setState(() => _isSubmitting = true);
    }

    Future<void> _reset() async {
        if(_isSubmitting) return;
        final confirmReset = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
                title: const Text('Reset'),
                content: const Text('Every field will be wiped!'),
                actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false), 
                    child: const Text('Cancel')
                ),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true), 
                    child: const Text('Reset')
                ),
                ],
            )
        );

        if(confirmReset != true || !mounted) return;
        _nameController.clear();
        _descriptionController.clear();
        _amountController.clear();
        _categoryController.clear();
        _formkey.currentState?.reset();
    }

    @override
    Widget build(BuildContext context) {
        return Form(
            key: _formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                    TextFormField(
                        controller: _nameController,
                        enabled: !_isSubmitting,
                        maxLength: 60,
                        decoration: const InputDecoration(
                            labelText: 'Title',
                            border: OutlineInputBorder(), 
                        ),
                        validator: (value){
                        if(value == null || value.trim().isEmpty) return 'Title Required';

                        return null;
                        },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                        controller: _amountController,
                        enabled: !_isSubmitting,
                        inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                            labelText: 'Amount',
                            border: OutlineInputBorder(), 
                        ),
                        validator: (value) {
                            final amount = int.tryParse(value ?? '');
                            if (amount == null || amount <= 0) {
                            return 'Enter a valid amount';
                            }
                            return null;
                        },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                        controller: _categoryController,
                        decoration: const InputDecoration(
                            labelText: 'Category',
                            border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                            return 'Enter a category';
                            }
                            return null;
                        },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                        controller: _descriptionController,
                        enabled: !_isSubmitting,
                        maxLines: 4,
                        decoration: const InputDecoration(
                            labelText: 'Description',
                            alignLabelWithHint: true,
                            border: OutlineInputBorder(),
                        ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                        children: [
                        FilledButton(
                            onPressed: _canSubmit ? _submit : null, 
                            child: _isSubmitting 
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                )
                                :  Text('Save task')
                        ),
                        const SizedBox(width: 10), 
                        TextButton(
                            onPressed: _isSubmitting ? null : _reset, 
                            child: Text('Reset')
                        )
                        ],
                    )
                ],
            ),
        );
    }
}