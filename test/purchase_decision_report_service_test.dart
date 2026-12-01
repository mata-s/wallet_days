import 'package:flutter_test/flutter_test.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/services/purchase_decision_report_service.dart';

PurchaseDecision decision({
  required String type,
  required int amount,
  String currencyCode = 'JPY',
  String? itemName,
  DateTime? createdAt,
}) {
  return PurchaseDecision()
    ..decision = type
    ..amount = amount
    ..currencyCode = currencyCode
    ..itemName = itemName
    ..currentRemainingBudget = 10000
    ..currentDailyBudget = 1000
    ..remainingBudgetAfterPurchase = 9000
    ..dailyBudgetAfterPurchase = 900
    ..remainingDays = 10
    ..createdAt = createdAt ?? DateTime(2026, 10, 10);
}

void main() {
  PurchaseDecisionReportSummary summarize(
    Iterable<PurchaseDecision> decisions, {
    String currencyCode = 'JPY',
  }) {
    return PurchaseDecisionReportService.summarize(
      decisions: decisions,
      currencyCode: currencyCode,
    );
  }

  test('empty decisions produce an empty summary', () {
    final summary = summarize(const []);
    expect(summary.hasDecisions, isFalse);
    expect(summary.totalDecisionCount, 0);
    expect(summary.skippedAmount, 0);
    expect(summary.largestSkippedPurchase, isNull);
  });

  test('purchased-only decisions are counted without skipped values', () {
    final summary = summarize([
      decision(type: 'purchased', amount: 1000),
      decision(type: 'purchased', amount: 2000),
    ]);
    expect(summary.totalDecisionCount, 2);
    expect(summary.purchasedCount, 2);
    expect(summary.skippedCount, 0);
    expect(summary.skippedAmount, 0);
    expect(summary.hasSkippedAmount, isFalse);
  });

  test('skipped-only decisions are counted and summed', () {
    final summary = summarize([
      decision(type: 'skipped', amount: 1200),
      decision(type: 'skipped', amount: 3800),
    ]);
    expect(summary.totalDecisionCount, 2);
    expect(summary.purchasedCount, 0);
    expect(summary.skippedCount, 2);
    expect(summary.skippedAmount, 5000);
  });

  test('mixed decisions have independent purchased and skipped counts', () {
    final summary = summarize([
      decision(type: 'purchased', amount: 1000),
      decision(type: 'skipped', amount: 2000),
      decision(type: 'skipped', amount: 3000),
    ]);
    expect(summary.totalDecisionCount, 3);
    expect(summary.purchasedCount, 1);
    expect(summary.skippedCount, 2);
  });

  test('largest skipped purchase retains display fields', () {
    final at = DateTime(2026, 10, 12);
    final summary = summarize([
      decision(type: 'skipped', amount: 12000, itemName: 'Sneakers'),
      decision(
        type: 'skipped',
        amount: 39800,
        itemName: 'AirPods Pro',
        createdAt: at,
      ),
    ]);
    expect(summary.largestSkippedPurchase?.itemName, 'AirPods Pro');
    expect(summary.largestSkippedPurchase?.amount, 39800);
    expect(summary.largestSkippedPurchase?.currencyCode, 'JPY');
    expect(summary.largestSkippedPurchase?.createdAt, at);
  });

  test('null and empty item names remain available for UI fallback', () {
    final nullName = summarize([
      decision(type: 'skipped', amount: 1000, itemName: null),
    ]);
    final emptyName = summarize([
      decision(type: 'skipped', amount: 1000, itemName: ''),
    ]);
    expect(nullName.largestSkippedPurchase?.itemName, isNull);
    expect(emptyName.largestSkippedPurchase?.itemName, '');
  });

  test('counts include every currency but money uses the report currency', () {
    final summary = summarize([
      decision(type: 'purchased', amount: 5000, currencyCode: 'USD'),
      decision(type: 'skipped', amount: 12000, currencyCode: 'JPY'),
      decision(type: 'skipped', amount: 999999, currencyCode: 'USD'),
    ]);
    expect(summary.totalDecisionCount, 3);
    expect(summary.purchasedCount, 1);
    expect(summary.skippedCount, 2);
    expect(summary.skippedAmount, 12000);
    expect(summary.largestSkippedPurchase?.amount, 12000);
    expect(summary.hasSkippedAmount, isTrue);
  });

  test('JSON passed to report generation matches the Dart summary', () {
    final summary = summarize([
      decision(type: 'purchased', amount: 1000),
      decision(type: 'skipped', amount: 2500, itemName: 'Bag'),
    ]);
    final json = summary.toJson();
    expect(json['totalDecisionCount'], 2);
    expect(json['purchasedCount'], 1);
    expect(json['skippedCount'], 1);
    expect(json['skippedAmount'], 2500);
    expect(json['currencyCode'], 'JPY');
    expect(
      (json['largestSkippedPurchase'] as Map<String, dynamic>)['amount'],
      2500,
    );
  });
}
