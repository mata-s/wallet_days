import 'package:isar_community/isar.dart';

part 'purchase_decision.g.dart';

@collection
class WishlistItem {
  Id id = Isar.autoIncrement;

  late String name;
  late int amount;
  late String currencyCode;
  late DateTime createdAt;
  late DateTime updatedAt;
}

@collection
class PurchaseDecision {
  Id id = Isar.autoIncrement;

  String? itemName;
  late int amount;
  late String currencyCode;
  late String decision;
  late int currentRemainingBudget;
  late int currentDailyBudget;
  late int remainingBudgetAfterPurchase;
  late int dailyBudgetAfterPurchase;
  late int remainingDays;
  late DateTime createdAt;
}
