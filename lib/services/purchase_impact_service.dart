enum PurchaseImpactLevel {
  comfortable,
  reduced,
  limited,
  significant,
  overBudget,
}

class PurchaseImpact {
  final int currentRemainingBudget;
  final int purchaseAmount;
  final int remainingDays;
  final int currentDailyBudget;
  final int remainingBudgetAfterPurchase;
  final int dailyBudgetAfterPurchase;
  final int? averageDailySpending;
  final PurchaseImpactLevel level;

  const PurchaseImpact({
    required this.currentRemainingBudget,
    required this.purchaseAmount,
    required this.remainingDays,
    required this.currentDailyBudget,
    required this.remainingBudgetAfterPurchase,
    required this.dailyBudgetAfterPurchase,
    required this.averageDailySpending,
    required this.level,
  });
}

/// Pure purchase-impact calculation kept separate from presentation so that
/// thresholds can evolve and future wishlist/report features can reuse it.
class PurchaseImpactService {
  static PurchaseImpact calculate({
    required int currentRemainingBudget,
    required int purchaseAmount,
    required int remainingDays,
    int? averageDailySpending,
  }) {
    assert(purchaseAmount > 0);

    final safeDays = remainingDays < 1 ? 1 : remainingDays;
    final after = currentRemainingBudget - purchaseAmount;
    final currentDaily = currentRemainingBudget ~/ safeDays;
    final afterDaily = after ~/ safeDays;
    final usableAverage =
        averageDailySpending != null && averageDailySpending > 0
        ? averageDailySpending
        : null;

    return PurchaseImpact(
      currentRemainingBudget: currentRemainingBudget,
      purchaseAmount: purchaseAmount,
      remainingDays: safeDays,
      currentDailyBudget: currentDaily,
      remainingBudgetAfterPurchase: after,
      dailyBudgetAfterPurchase: afterDaily,
      averageDailySpending: usableAverage,
      level: _level(
        currentRemainingBudget: currentRemainingBudget,
        purchaseAmount: purchaseAmount,
        dailyBudgetAfterPurchase: afterDaily,
        averageDailySpending: usableAverage,
      ),
    );
  }

  static PurchaseImpactLevel _level({
    required int currentRemainingBudget,
    required int purchaseAmount,
    required int dailyBudgetAfterPurchase,
    required int? averageDailySpending,
  }) {
    if (purchaseAmount > currentRemainingBudget) {
      return PurchaseImpactLevel.overBudget;
    }

    if (averageDailySpending != null) {
      final ratio = dailyBudgetAfterPurchase / averageDailySpending;
      if (ratio >= 1.25) return PurchaseImpactLevel.comfortable;
      if (ratio >= 0.9) return PurchaseImpactLevel.reduced;
      if (ratio >= 0.6) return PurchaseImpactLevel.limited;
      return PurchaseImpactLevel.significant;
    }

    if (currentRemainingBudget <= 0) return PurchaseImpactLevel.significant;
    final reduction = purchaseAmount / currentRemainingBudget;
    if (reduction <= 0.15) return PurchaseImpactLevel.comfortable;
    if (reduction <= 0.35) return PurchaseImpactLevel.reduced;
    if (reduction <= 0.6) return PurchaseImpactLevel.limited;
    return PurchaseImpactLevel.significant;
  }
}
