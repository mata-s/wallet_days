import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:saiyome/models/budget_history.dart';
import 'package:saiyome/models/expense.dart';
import 'package:saiyome/models/income_fixed_cost_setting.dart';
import 'package:saiyome/models/isar_service.dart';
import 'package:saiyome/models/purchase_decision.dart';

class AccountDataSyncResult {
  final int expenseCount;
  final int historyCount;
  final bool hasBudgetSetting;
  final bool hasIncomeFixedCostSetting;

  const AccountDataSyncResult({
    required this.expenseCount,
    required this.historyCount,
    required this.hasBudgetSetting,
    required this.hasIncomeFixedCostSetting,
  });
}

class AccountDataSyncService {
  static final _client = Supabase.instance.client;

  static Future<AccountDataSyncResult> syncFromCloudToLocal() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw Exception('ログインユーザーが見つかりません');
    }

    final userId = user.id;
    debugPrint('[AccountDataSyncService] sync start: userId=$userId');

    final expenseRows = await _client
        .from('expenses')
        .select()
        .eq('user_id', userId)
        .order('created_at');

    final budgetSettingRow = await _client
        .from('budget_settings')
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    final incomeFixedCostRow = await _client
        .from('income_fixed_cost_settings')
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    final historyRows = await _client
        .from('budget_histories')
        .select()
        .eq('user_id', userId)
        .order('end_date');

    final wishlistRows = await _client
        .from('wishlist_items')
        .select()
        .eq('user_id', userId)
        .order('created_at');

    final purchaseDecisionRows = await _client
        .from('purchase_decisions')
        .select()
        .eq('user_id', userId)
        .order('created_at');

    debugPrint(
      '[AccountDataSyncService] fetched: '
      'expenses=${expenseRows.length}, '
      'histories=${historyRows.length}, '
      'hasBudgetSetting=${budgetSettingRow != null}, '
      'hasIncomeFixedCostSetting=${incomeFixedCostRow != null}',
    );

    final expenses = _mapExpenses(expenseRows);
    final budgetSetting = _mapBudgetSetting(budgetSettingRow);
    final incomeFixedCostSetting = _mapIncomeFixedCostSetting(
      incomeFixedCostRow,
    );
    final histories = _mapBudgetHistories(historyRows);
    final wishlistItems = _mapWishlistItems(wishlistRows);
    final purchaseDecisions = _mapPurchaseDecisions(purchaseDecisionRows);

    await IsarService.replaceAllData(
      expenses: expenses,
      budgetSetting: budgetSetting,
      incomeFixedCostSetting: incomeFixedCostSetting,
      budgetHistories: histories,
      wishlistItems: wishlistItems,
      purchaseDecisions: purchaseDecisions,
    );

    debugPrint(
      '[AccountDataSyncService] sync success: '
      'expenses=${expenses.length}, '
      'histories=${histories.length}',
    );

    return AccountDataSyncResult(
      expenseCount: expenses.length,
      historyCount: histories.length,
      hasBudgetSetting: budgetSetting != null,
      hasIncomeFixedCostSetting: incomeFixedCostSetting != null,
    );
  }

  static List<WishlistItem> _mapWishlistItems(dynamic rows) {
    if (rows is! List) return [];
    return rows.whereType<Map>().map((row) {
      final map = Map<String, dynamic>.from(row);
      return WishlistItem()
        ..id = (map['local_id'] as num?)?.toInt() ?? 0
        ..name = map['name']?.toString() ?? ''
        ..amount = (map['amount'] as num?)?.toInt() ?? 0
        ..currencyCode = map['currency']?.toString() ?? 'JPY'
        ..createdAt =
            DateTime.tryParse(map['created_at']?.toString() ?? '') ??
            DateTime.now()
        ..updatedAt =
            DateTime.tryParse(map['updated_at']?.toString() ?? '') ??
            DateTime.now();
    }).toList();
  }

  static List<PurchaseDecision> _mapPurchaseDecisions(dynamic rows) {
    if (rows is! List) return [];
    return rows.whereType<Map>().map((row) {
      final map = Map<String, dynamic>.from(row);
      return PurchaseDecision()
        ..id = (map['local_id'] as num?)?.toInt() ?? 0
        ..itemName = map['item_name']?.toString()
        ..amount = (map['amount'] as num?)?.toInt() ?? 0
        ..currencyCode = map['currency']?.toString() ?? 'JPY'
        ..decision = map['decision']?.toString() ?? 'skipped'
        ..currentRemainingBudget =
            (map['current_remaining_budget'] as num?)?.toInt() ?? 0
        ..currentDailyBudget =
            (map['current_daily_budget'] as num?)?.toInt() ?? 0
        ..remainingBudgetAfterPurchase =
            (map['remaining_budget_after_purchase'] as num?)?.toInt() ?? 0
        ..dailyBudgetAfterPurchase =
            (map['daily_budget_after_purchase'] as num?)?.toInt() ?? 0
        ..remainingDays = (map['remaining_days'] as num?)?.toInt() ?? 1
        ..createdAt =
            DateTime.tryParse(map['created_at']?.toString() ?? '') ??
            DateTime.now();
    }).toList();
  }

  static List<Expense> _mapExpenses(dynamic rows) {
    if (rows is! List) return [];

    return rows.whereType<Map>().map((row) {
      final map = Map<String, dynamic>.from(row);

      final expense = Expense()
        ..id = (map['local_id'] as num?)?.toInt() ?? 0
        ..amount = (map['amount'] as num?)?.toInt() ?? 0
        ..storeName = map['store_name']?.toString() ?? ''
        ..category = map['category']?.toString() ?? ''
        ..roastMessage = map['roast_message']?.toString() ?? ''
        ..spentAt = DateTime.tryParse(map['created_at']?.toString() ?? '')
        ..createdAt =
            DateTime.tryParse(map['recorded_at']?.toString() ?? '') ??
            DateTime.tryParse(map['created_at']?.toString() ?? '') ??
            DateTime.now();

      return expense;
    }).toList();
  }

  static BudgetSetting? _mapBudgetSetting(dynamic row) {
    if (row == null || row is! Map) return null;

    final map = Map<String, dynamic>.from(row);

    final setting = BudgetSetting()
      ..totalBudget = (map['total_budget'] as num?)?.toInt() ?? 0
      ..cycleStartDay = (map['cycle_start_day'] as num?)?.toInt() ?? 1
      ..pendingCycleStartDay = null
      ..useCategoryBudget = (map['use_category_budget'] as bool?) ?? false
      ..updatedAt =
          DateTime.tryParse(map['updated_at']?.toString() ?? '') ??
          DateTime.now();

    final categories = map['categories_json'];
    if (categories is List) {
      setting.categories = categories.whereType<Map>().map((item) {
        final c = Map<String, dynamic>.from(item);
        return BudgetCategory()
          ..name = c['name']?.toString() ?? ''
          ..badge = c['badge']?.toString() ?? ''
          ..budget = (c['budget'] as num?)?.toInt() ?? 0;
      }).toList();
    } else {
      setting.categories = [];
    }

    return setting;
  }

  static IncomeFixedCostSetting? _mapIncomeFixedCostSetting(dynamic row) {
    if (row == null || row is! Map) return null;

    final map = Map<String, dynamic>.from(row);

    final setting = IncomeFixedCostSetting()
      ..income = (map['monthly_income'] as num?)?.toInt() ?? 0
      ..fixedCostTotal = (map['fixed_cost_total'] as num?)?.toInt() ?? 0;

    final itemsJson = map['fixed_cost_items_json'];
    if (itemsJson is List) {
      setting.items = itemsJson.whereType<Map>().map((item) {
        final m = Map<String, dynamic>.from(item);
        return IncomeFixedCostItem()
          ..name = m['name']?.toString() ?? ''
          ..amount = (m['amount'] as num?)?.toInt() ?? 0;
      }).toList();
    } else {
      setting.items = <IncomeFixedCostItem>[];
    }

    return setting;
  }

  static List<BudgetHistory> _mapBudgetHistories(dynamic rows) {
    if (rows is! List) return [];

    final mapped = rows.whereType<Map>().map((row) {
      final map = Map<String, dynamic>.from(row);

      final history = BudgetHistory()
        ..id = (map['local_id'] as num?)?.toInt() ?? 0
        ..startDate = _parseDateOnly(map['start_date'])
        ..endDate = _parseDateOnly(map['end_date'])
        ..totalBudget = (map['total_budget'] as num?)?.toInt() ?? 0
        ..totalExpense = (map['total_expense'] as num?)?.toInt() ?? 0
        ..isAchieved = (map['is_achieved'] as bool?) ?? false
        ..streak = (map['streak'] as num?)?.toInt() ?? 0
        ..bestStreak = (map['best_streak'] as num?)?.toInt() ?? 0
        ..createdAt =
            DateTime.tryParse(map['created_at']?.toString() ?? '') ??
            DateTime.now();

      return history;
    }).toList();

    final byPeriod = <String, BudgetHistory>{};

    for (final history in mapped) {
      final key = _historyPeriodKey(history.startDate, history.endDate);
      final existing = byPeriod[key];

      if (existing == null || _shouldPreferHistory(history, existing)) {
        byPeriod[key] = history;
      }
    }

    final deduped = byPeriod.values.toList()
      ..sort((a, b) => a.endDate.compareTo(b.endDate));

    if (mapped.length != deduped.length) {
      debugPrint(
        '[AccountDataSyncService] deduped budgetHistories ${mapped.length} -> ${deduped.length}',
      );
    }

    return deduped;
  }

  static DateTime _parseDateOnly(dynamic value) {
    final parsed = DateTime.tryParse(value?.toString() ?? '');
    final local = parsed?.toLocal() ?? DateTime.now();
    return DateTime(local.year, local.month, local.day);
  }

  static String _historyPeriodKey(DateTime start, DateTime end) {
    String two(int value) => value.toString().padLeft(2, '0');
    final startKey = '${start.year}-${two(start.month)}-${two(start.day)}';
    final endKey = '${end.year}-${two(end.month)}-${two(end.day)}';
    return '$startKey/$endKey';
  }

  static bool _shouldPreferHistory(
    BudgetHistory candidate,
    BudgetHistory existing,
  ) {
    final createdCompare = candidate.createdAt.compareTo(existing.createdAt);
    if (createdCompare != 0) return createdCompare > 0;
    return candidate.id > existing.id;
  }
}
