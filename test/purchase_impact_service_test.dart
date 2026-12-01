import 'package:flutter_test/flutter_test.dart';
import 'package:saiyome/services/purchase_impact_service.dart';

void main() {
  group('PurchaseImpactService', () {
    test('calculates remaining and daily budgets', () {
      final result = PurchaseImpactService.calculate(
        currentRemainingBudget: 41000,
        purchaseAmount: 12000,
        remainingDays: 28,
        averageDailySpending: 2250,
      );

      expect(result.remainingBudgetAfterPurchase, 29000);
      expect(result.currentDailyBudget, 1464);
      expect(result.dailyBudgetAfterPurchase, 1035);
      expect(result.level, PurchaseImpactLevel.significant);
    });

    test('marks a purchase over the remaining budget', () {
      final result = PurchaseImpactService.calculate(
        currentRemainingBudget: 41000,
        purchaseAmount: 50000,
        remainingDays: 28,
      );

      expect(result.remainingBudgetAfterPurchase, -9000);
      expect(result.dailyBudgetAfterPurchase, -321);
      expect(result.level, PurchaseImpactLevel.overBudget);
    });

    test('works without spending history', () {
      final result = PurchaseImpactService.calculate(
        currentRemainingBudget: 100000,
        purchaseAmount: 10000,
        remainingDays: 20,
      );

      expect(result.averageDailySpending, isNull);
      expect(result.level, PurchaseImpactLevel.comfortable);
    });

    test('uses one safe day after the period ends', () {
      final result = PurchaseImpactService.calculate(
        currentRemainingBudget: 1000,
        purchaseAmount: 200,
        remainingDays: 0,
      );

      expect(result.remainingDays, 1);
      expect(result.dailyBudgetAfterPurchase, 800);
    });
  });
}
