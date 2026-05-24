import 'package:hive/hive.dart';

part 'expense.g.dart';

@HiveType(typeId: 0)
class Expense extends HiveObject {
  @HiveField(0)
  double amount;

  @HiveField(1)
  String description;

  @HiveField(2)
  String category; // food, entertainment, transport, rent, health, misc

  @HiveField(3)
  DateTime date; // stored in UTC

  Expense({
    required this.amount,
    required this.description,
    required this.category,
    required this.date,
  });
}
