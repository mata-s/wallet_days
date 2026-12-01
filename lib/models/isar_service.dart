import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saiyome/models/expense.dart';
import 'package:saiyome/models/expense_occurrence.dart';
import 'package:saiyome/models/income_fixed_cost_setting.dart';
import 'package:saiyome/models/budget_history.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/widget_sync_service.dart';

class IsarService {
  static late Isar isar;

  static Future<void> init() async {
    if (Isar.instanceNames.isNotEmpty) {
      isar = Isar.getInstance()!;
      return;
    }

    final dir = await getApplicationDocumentsDirectory();

    isar = await Isar.open([
      ExpenseSchema,
      ExpenseOccurrenceSchema,
      BudgetSettingSchema,
      IncomeFixedCostSettingSchema,
      BudgetHistorySchema,
      WishlistItemSchema,
      PurchaseDecisionSchema,
    ], directory: dir.path);
  }

  static Future<void> _recalculateBudgetHistoryForDate(
    DateTime targetDate,
  ) async {
    final histories = await isar.budgetHistorys.where().findAll();

    BudgetHistory? matchedHistory;
    for (final history in histories) {
      final isInRange =
          !targetDate.isBefore(history.startDate) &&
          !targetDate.isAfter(history.endDate);
      if (isInRange) {
        matchedHistory = history;
        break;
      }
    }

    if (matchedHistory == null) return;

    final expenses = await getExpenses();
    final totalExpense = expenses
        .where(
          (expense) =>
              !expense.effectiveSpentAt.isBefore(matchedHistory!.startDate) &&
              expense.effectiveSpentAt.isBefore(matchedHistory.endDate),
        )
        .fold<int>(0, (sum, expense) => sum + expense.amount.toInt());

    matchedHistory.totalExpense = totalExpense;
    matchedHistory.isAchieved = matchedHistory.totalBudget > 0
        ? totalExpense <= matchedHistory.totalBudget
        : false;

    await isar.writeTxn(() async {
      await isar.budgetHistorys.put(matchedHistory!);
    });
  }

  static Future<void> _recalculateBudgetHistoryForDateRange(
    DateTime? previousDate,
    DateTime currentDate,
  ) async {
    if (previousDate != null) {
      await _recalculateBudgetHistoryForDate(previousDate);
    }
    await _recalculateBudgetHistoryForDate(currentDate);
  }

  static Future<void> saveExpense(Expense expense) async {
    DateTime? previousSpentAt;
    if (expense.id != Isar.autoIncrement) {
      final existing = await getExpenseById(expense.id);
      previousSpentAt = existing?.effectiveSpentAt;
    }

    await isar.writeTxn(() async {
      expense.id = await isar.expenses.put(expense);
      if (expense.spentAt != null) {
        await isar.expenseOccurrences.put(
          ExpenseOccurrence()
            ..id = expense.id
            ..spentAt = expense.spentAt!,
        );
      } else {
        await isar.expenseOccurrences.delete(expense.id);
      }
    });

    await _recalculateBudgetHistoryForDateRange(
      previousSpentAt,
      expense.effectiveSpentAt,
    );

    final histories = await getBudgetHistories();
    if (histories.isNotEmpty) {
      final current = histories.first;
      final remaining = current.totalBudget - current.totalExpense;
      await WidgetSyncService.updateRemainingBudget(
        remaining,
        totalBudget: current.totalBudget,
      );
    }
  }

  static Future<void> deleteExpense(int id) async {
    final existing = await getExpenseById(id);

    await isar.writeTxn(() async {
      await isar.expenses.delete(id);
      await isar.expenseOccurrences.delete(id);
    });

    if (existing != null) {
      await _recalculateBudgetHistoryForDate(existing.effectiveSpentAt);
    }
  }

  static Future<Expense?> getExpenseById(int id) async {
    final expense = await isar.expenses.get(id);
    if (expense == null) return null;
    final occurrence = await isar.expenseOccurrences.get(id);
    expense.spentAt = occurrence?.spentAt;
    return expense;
  }

  static Future<List<Expense>> getExpenses() async {
    final expenses = await isar.expenses
        .where()
        .sortByCreatedAtDesc()
        .findAll();
    if (expenses.isEmpty) return expenses;

    final occurrences = await isar.expenseOccurrences.where().findAll();
    final spentAtByExpenseId = <int, DateTime>{
      for (final occurrence in occurrences) occurrence.id: occurrence.spentAt,
    };
    for (final expense in expenses) {
      expense.spentAt = spentAtByExpenseId[expense.id];
    }
    return expenses;
  }

  static Future<void> saveBudgetSetting(BudgetSetting budgetSetting) async {
    final existing = await getBudgetSetting();

    // 既存の currentBudgetHistoryLocalId を保持（新しい値が null の場合）
    if (budgetSetting.currentBudgetHistoryLocalId == null &&
        existing?.currentBudgetHistoryLocalId != null) {
      budgetSetting.currentBudgetHistoryLocalId =
          existing!.currentBudgetHistoryLocalId;
    }

    print(
      '[IsarService] saveBudgetSetting '
      'currentBudgetHistoryLocalId=${budgetSetting.currentBudgetHistoryLocalId}',
    );

    await isar.writeTxn(() async {
      await isar.budgetSettings.clear();
      await isar.budgetSettings.put(budgetSetting);
    });

    final reloaded = await getBudgetSetting();
    print(
      '[IsarService] reloaded currentBudgetHistoryLocalId=${reloaded?.currentBudgetHistoryLocalId}',
    );
  }

  static Future<BudgetSetting?> getBudgetSetting() async {
    return isar.budgetSettings.where().findFirst();
  }

  static Future<IncomeFixedCostSetting?> getIncomeFixedCostSetting() async {
    return isar.incomeFixedCostSettings.where().findFirst();
  }

  static Future<void> saveIncomeFixedCostSetting({
    required int income,
    required int fixedCostTotal,
    required List<Map<String, dynamic>> items,
  }) async {
    final setting = IncomeFixedCostSetting()
      ..id = 1
      ..income = income
      ..fixedCostTotal = fixedCostTotal
      ..updatedAt = DateTime.now();

    setting.items = items
        .map(
          (item) => IncomeFixedCostItem()
            ..name = (item['name'] as String?) ?? ''
            ..amount = (item['amount'] as int?) ?? 0,
        )
        .toList();

    await isar.writeTxn(() async {
      await isar.incomeFixedCostSettings.put(setting);
    });
  }

  static Future<BudgetHistory?> getBudgetHistoryByPeriod(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final all = await isar.budgetHistorys.where().findAll();

    for (final item in all) {
      final sameStart =
          item.startDate.year == startDate.year &&
          item.startDate.month == startDate.month &&
          item.startDate.day == startDate.day;
      final sameEnd =
          item.endDate.year == endDate.year &&
          item.endDate.month == endDate.month &&
          item.endDate.day == endDate.day;

      if (sameStart && sameEnd) {
        return item;
      }
    }

    return null;
  }

  static String _budgetHistoryPeriodKey(DateTime startDate, DateTime endDate) {
    String two(int value) => value.toString().padLeft(2, '0');
    final startKey =
        '${startDate.year}-${two(startDate.month)}-${two(startDate.day)}';
    final endKey = '${endDate.year}-${two(endDate.month)}-${two(endDate.day)}';
    return '$startKey/$endKey';
  }

  static List<BudgetHistory> _dedupeBudgetHistoriesByExactPeriod(
    List<BudgetHistory> histories,
  ) {
    final byPeriod = <String, BudgetHistory>{};

    for (final history in histories) {
      final key = _budgetHistoryPeriodKey(history.startDate, history.endDate);
      final existing = byPeriod[key];

      if (existing == null || history.createdAt.isAfter(existing.createdAt)) {
        byPeriod[key] = history;
      }
    }

    return byPeriod.values.toList();
  }

  static Future<List<BudgetHistory>> getBudgetHistories() async {
    return isar.budgetHistorys.where().sortByEndDateDesc().findAll();
  }

  static Future<void> saveBudgetHistory(BudgetHistory history) async {
    if (history.id == Isar.autoIncrement || history.id == 0) {
      final existing = await getBudgetHistoryByPeriod(
        history.startDate,
        history.endDate,
      );

      if (existing != null) {
        history.id = existing.id;
      }
    }

    await isar.writeTxn(() async {
      await isar.budgetHistorys.put(history);
    });
  }

  static Future<BudgetHistory?> getBudgetHistoryById(int id) async {
    return await isar.budgetHistorys.get(id);
  }

  static Future<void> deleteBudgetHistoriesByIds(List<int> ids) async {
    if (ids.isEmpty) return;
    await isar.writeTxn(() async {
      await isar.budgetHistorys.deleteAll(ids);
    });
  }

  static Future<WishlistItem> saveWishlistItem(WishlistItem item) async {
    await isar.writeTxn(() async {
      item.id = await isar.wishlistItems.put(item);
    });
    return item;
  }

  static Future<List<WishlistItem>> getWishlistItems() async {
    return isar.wishlistItems.where().sortByCreatedAtDesc().findAll();
  }

  static Future<void> deleteWishlistItem(int id) async {
    await isar.writeTxn(() async {
      await isar.wishlistItems.delete(id);
    });
  }

  static Future<PurchaseDecision> savePurchaseDecision(
    PurchaseDecision decision,
  ) async {
    await isar.writeTxn(() async {
      decision.id = await isar.purchaseDecisions.put(decision);
    });
    return decision;
  }

  static Future<List<PurchaseDecision>> getPurchaseDecisions({
    DateTime? start,
    DateTime? end,
  }) async {
    final all = await isar.purchaseDecisions
        .where()
        .sortByCreatedAtDesc()
        .findAll();
    if (start == null && end == null) return all;
    return all.where((decision) {
      if (start != null && decision.createdAt.isBefore(start)) return false;
      if (end != null && !decision.createdAt.isBefore(end)) return false;
      return true;
    }).toList();
  }

  static Future<PurchaseDecision> completeWishlistPurchase({
    required int wishlistItemId,
    required PurchaseDecision decision,
  }) async {
    await isar.writeTxn(() async {
      decision.id = await isar.purchaseDecisions.put(decision);
      await isar.wishlistItems.delete(wishlistItemId);
    });
    return decision;
  }

  static Future<void> replaceAllData({
    required List<Expense> expenses,
    required BudgetSetting? budgetSetting,
    required IncomeFixedCostSetting? incomeFixedCostSetting,
    required List<BudgetHistory> budgetHistories,
    required List<WishlistItem> wishlistItems,
    required List<PurchaseDecision> purchaseDecisions,
  }) async {
    await isar.writeTxn(() async {
      await isar.expenses.clear();
      await isar.expenseOccurrences.clear();
      await isar.budgetSettings.clear();
      await isar.incomeFixedCostSettings.clear();
      await isar.budgetHistorys.clear();
      await isar.wishlistItems.clear();
      await isar.purchaseDecisions.clear();

      if (expenses.isNotEmpty) {
        await isar.expenses.putAll(expenses);
        await isar.expenseOccurrences.putAll(
          expenses
              .where((expense) => expense.spentAt != null)
              .map(
                (expense) => ExpenseOccurrence()
                  ..id = expense.id
                  ..spentAt = expense.spentAt!,
              )
              .toList(),
        );
      }

      if (budgetSetting != null) {
        await isar.budgetSettings.put(budgetSetting);
      }

      if (incomeFixedCostSetting != null) {
        await isar.incomeFixedCostSettings.put(incomeFixedCostSetting);
      }

      if (budgetHistories.isNotEmpty) {
        final dedupedBudgetHistories = _dedupeBudgetHistoriesByExactPeriod(
          budgetHistories,
        );
        await isar.budgetHistorys.putAll(dedupedBudgetHistories);
      }

      if (wishlistItems.isNotEmpty) {
        await isar.wishlistItems.putAll(wishlistItems);
      }

      if (purchaseDecisions.isNotEmpty) {
        await isar.purchaseDecisions.putAll(purchaseDecisions);
      }
    });
  }
}
