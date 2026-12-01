import 'package:flutter/foundation.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PurchaseDecisionSyncService {
  static final _client = Supabase.instance.client;
  static String? get _userId => _client.auth.currentUser?.id;

  static Map<String, dynamic> _row(
    PurchaseDecision decision,
    String userId,
  ) => {
    'user_id': userId,
    'local_id': decision.id,
    'item_name': decision.itemName,
    'amount': decision.amount,
    'currency': decision.currencyCode,
    'decision': decision.decision,
    'current_remaining_budget': decision.currentRemainingBudget,
    'current_daily_budget': decision.currentDailyBudget,
    'remaining_budget_after_purchase': decision.remainingBudgetAfterPurchase,
    'daily_budget_after_purchase': decision.dailyBudgetAfterPurchase,
    'remaining_days': decision.remainingDays,
    'created_at': decision.createdAt.toIso8601String(),
  };

  static Future<void> syncDecision(PurchaseDecision decision) async {
    final userId = _userId;
    if (userId == null) return;
    await _client
        .from('purchase_decisions')
        .upsert(_row(decision, userId), onConflict: 'user_id,local_id');
  }

  static Future<void> syncDecisions(List<PurchaseDecision> decisions) async {
    final userId = _userId;
    if (userId == null || decisions.isEmpty) return;
    await _client
        .from('purchase_decisions')
        .upsert(
          decisions.map((decision) => _row(decision, userId)).toList(),
          onConflict: 'user_id,local_id',
        );
    debugPrint(
      '[PurchaseDecisionSyncService] synced ${decisions.length} decisions',
    );
  }
}
