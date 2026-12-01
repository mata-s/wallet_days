import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:saiyome/models/budget_history.dart';
import 'package:saiyome/models/expense.dart';
import 'package:saiyome/models/expense_occurrence.dart';
import 'package:saiyome/models/income_fixed_cost_setting.dart';
import 'package:saiyome/models/isar_service.dart';
import 'package:saiyome/models/purchase_decision.dart';

void main() {
  late Directory directory;
  Isar? testIsar;

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
  });

  tearDownAll(() async {
    final downloadedLibrary = File('libisar.dylib');
    if (await downloadedLibrary.exists()) await downloadedLibrary.delete();
  });

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('wallet_days_purchase_');
    testIsar = await Isar.open(
      [
        ExpenseSchema,
        ExpenseOccurrenceSchema,
        BudgetSettingSchema,
        IncomeFixedCostSettingSchema,
        BudgetHistorySchema,
        WishlistItemSchema,
        PurchaseDecisionSchema,
      ],
      directory: directory.path,
      name: 'purchase_test_${DateTime.now().microsecondsSinceEpoch}',
    );
    IsarService.isar = testIsar!;
  });

  tearDown(() async {
    await testIsar?.close(deleteFromDisk: true);
    testIsar = null;
    if (await directory.exists()) await directory.delete(recursive: true);
  });

  test('expense date persists without changing the Expense schema', () async {
    final recordedAt = DateTime(2026, 10, 6, 12);
    final spentAt = DateTime(2026, 10, 3);
    final expense = Expense()
      ..amount = 1200
      ..storeName = 'Cafe'
      ..category = 'Food'
      ..createdAt = recordedAt
      ..spentAt = spentAt;

    await IsarService.saveExpense(expense);

    final restored = (await IsarService.getExpenses()).single;
    expect(restored.storeName, 'Cafe');
    expect(restored.createdAt, recordedAt);
    expect(restored.effectiveSpentAt, spentAt);
    expect(await testIsar!.expenseOccurrences.count(), 1);
  });

  test('wishlist CRUD works entirely in Isar', () async {
    final now = DateTime(2026, 10, 4);
    final item = await IsarService.saveWishlistItem(
      WishlistItem()
        ..name = 'Sneakers'
        ..amount = 12000
        ..currencyCode = 'JPY'
        ..createdAt = now
        ..updatedAt = now,
    );

    expect(item.id, isNot(Isar.autoIncrement));
    expect((await IsarService.getWishlistItems()).single.name, 'Sneakers');

    await IsarService.deleteWishlistItem(item.id);
    expect(await IsarService.getWishlistItems(), isEmpty);
  });

  test('wishlist purchase adds history and removes item atomically', () async {
    final now = DateTime(2026, 10, 4);
    final item = await IsarService.saveWishlistItem(
      WishlistItem()
        ..name = 'Sneakers'
        ..amount = 12000
        ..currencyCode = 'JPY'
        ..createdAt = now
        ..updatedAt = now,
    );

    await IsarService.completeWishlistPurchase(
      wishlistItemId: item.id,
      decision: PurchaseDecision()
        ..itemName = item.name
        ..amount = item.amount
        ..currencyCode = item.currencyCode
        ..decision = 'purchased'
        ..currentRemainingBudget = 41000
        ..currentDailyBudget = 1464
        ..remainingBudgetAfterPurchase = 29000
        ..dailyBudgetAfterPurchase = 1035
        ..remainingDays = 28
        ..createdAt = now,
    );

    expect(await IsarService.getWishlistItems(), isEmpty);
    final decisions = await IsarService.getPurchaseDecisions();
    expect(decisions.single.decision, 'purchased');
    expect(decisions.single.itemName, 'Sneakers');
  });

  test('purchase decisions can be queried by half-open period', () async {
    Future<void> save(DateTime createdAt) => IsarService.savePurchaseDecision(
      PurchaseDecision()
        ..itemName = null
        ..amount = 1000
        ..currencyCode = 'JPY'
        ..decision = 'skipped'
        ..currentRemainingBudget = 10000
        ..currentDailyBudget = 1000
        ..remainingBudgetAfterPurchase = 9000
        ..dailyBudgetAfterPurchase = 900
        ..remainingDays = 10
        ..createdAt = createdAt,
    );

    await save(DateTime(2026, 9, 30));
    await save(DateTime(2026, 10, 10));
    await save(DateTime(2026, 11, 1));

    final october = await IsarService.getPurchaseDecisions(
      start: DateTime(2026, 10, 1),
      end: DateTime(2026, 11, 1),
    );
    expect(october, hasLength(1));
    expect(october.single.createdAt, DateTime(2026, 10, 10));
  });

  test('period query includes start and excludes end exactly', () async {
    final start = DateTime(2026, 9, 25);
    final end = DateTime(2026, 10, 25);

    Future<void> save(DateTime createdAt) => IsarService.savePurchaseDecision(
      PurchaseDecision()
        ..itemName = 'Boundary item'
        ..amount = 1000
        ..currencyCode = 'JPY'
        ..decision = 'skipped'
        ..currentRemainingBudget = 10000
        ..currentDailyBudget = 1000
        ..remainingBudgetAfterPurchase = 9000
        ..dailyBudgetAfterPurchase = 900
        ..remainingDays = 10
        ..createdAt = createdAt,
    );

    await save(start);
    await save(end);

    final result = await IsarService.getPurchaseDecisions(
      start: start,
      end: end,
    );
    expect(result, hasLength(1));
    expect(result.single.createdAt, start);
  });

  test('switching report periods returns only decisions for each period', () async {
    Future<void> save(String name, DateTime createdAt) =>
        IsarService.savePurchaseDecision(
          PurchaseDecision()
            ..itemName = name
            ..amount = 1000
            ..currencyCode = 'JPY'
            ..decision = 'skipped'
            ..currentRemainingBudget = 10000
            ..currentDailyBudget = 1000
            ..remainingBudgetAfterPurchase = 9000
            ..dailyBudgetAfterPurchase = 900
            ..remainingDays = 10
            ..createdAt = createdAt,
        );

    await save('Older report', DateTime(2026, 8, 30));
    await save('Latest report', DateTime(2026, 9, 30));

    final latest = await IsarService.getPurchaseDecisions(
      start: DateTime(2026, 9, 25),
      end: DateTime(2026, 10, 25),
    );
    final older = await IsarService.getPurchaseDecisions(
      start: DateTime(2026, 8, 25),
      end: DateTime(2026, 9, 25),
    );

    expect(latest.single.itemName, 'Latest report');
    expect(older.single.itemName, 'Older report');
  });
}
