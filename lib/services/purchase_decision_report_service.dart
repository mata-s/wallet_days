import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/services/purchase_decision_service.dart';

class LargestSkippedPurchase {
  final String? itemName;
  final int amount;
  final String currencyCode;
  final DateTime createdAt;

  const LargestSkippedPurchase({
    required this.itemName,
    required this.amount,
    required this.currencyCode,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'itemName': itemName,
    'amount': amount,
    'currencyCode': currencyCode,
    'createdAt': createdAt.toIso8601String(),
  };
}

class PurchaseDecisionReportSummary {
  final int totalDecisionCount;
  final int purchasedCount;
  final int skippedCount;
  final int skippedAmount;
  final String currencyCode;
  final LargestSkippedPurchase? largestSkippedPurchase;

  const PurchaseDecisionReportSummary({
    required this.totalDecisionCount,
    required this.purchasedCount,
    required this.skippedCount,
    required this.skippedAmount,
    required this.currencyCode,
    required this.largestSkippedPurchase,
  });

  bool get hasDecisions => totalDecisionCount > 0;
  bool get hasSkippedDecisions => skippedCount > 0;
  bool get hasSkippedAmount => largestSkippedPurchase != null;

  Map<String, dynamic> toJson() => {
    'totalDecisionCount': totalDecisionCount,
    'purchasedCount': purchasedCount,
    'skippedCount': skippedCount,
    'skippedAmount': skippedAmount,
    'currencyCode': currencyCode,
    'largestSkippedPurchase': largestSkippedPurchase?.toJson(),
  };
}

class PurchaseDecisionReportService {
  static Future<PurchaseDecisionReportSummary> load({
    required DateTime periodStart,
    required DateTime periodEnd,
    required String currencyCode,
  }) async {
    final decisions = await PurchaseDecisionService.getPurchaseDecisions(
      start: periodStart,
      end: periodEnd,
    );
    return summarize(decisions: decisions, currencyCode: currencyCode);
  }

  static PurchaseDecisionReportSummary summarize({
    required Iterable<PurchaseDecision> decisions,
    required String currencyCode,
  }) {
    final all = decisions.toList(growable: false);
    final purchasedCount = all
        .where((decision) => decision.decision == 'purchased')
        .length;
    final skipped = all
        .where((decision) => decision.decision == 'skipped')
        .toList();
    final comparableSkipped = skipped
        .where((decision) => decision.currencyCode == currencyCode)
        .toList(growable: false);

    PurchaseDecision? largest;
    for (final decision in comparableSkipped) {
      if (largest == null || decision.amount > largest.amount) {
        largest = decision;
      }
    }

    return PurchaseDecisionReportSummary(
      totalDecisionCount: all.length,
      purchasedCount: purchasedCount,
      skippedCount: skipped.length,
      skippedAmount: comparableSkipped.fold<int>(
        0,
        (sum, decision) => sum + decision.amount,
      ),
      currencyCode: currencyCode,
      largestSkippedPurchase: largest == null
          ? null
          : LargestSkippedPurchase(
              itemName: largest.itemName,
              amount: largest.amount,
              currencyCode: largest.currencyCode,
              createdAt: largest.createdAt,
            ),
    );
  }
}
