class Expense {
  Expense({
    required this.id,
    required this.name,
    required this.amount,
    this.description='',
    required this.category
  });

  final String id;
  String name;
  int amount;
  String description;
  String category;
}