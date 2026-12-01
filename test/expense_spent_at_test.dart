import 'package:flutter_test/flutter_test.dart';
import 'package:saiyome/models/expense.dart';
import 'package:saiyome/services/budget_history_service.dart';

Expense expense({required DateTime createdAt, DateTime? spentAt}) {
  return Expense()
    ..amount = 1000
    ..storeName = 'Store'
    ..category = 'Food'
    ..createdAt = createdAt
    ..spentAt = spentAt;
}

void main() {
  test('existing expenses use createdAt when spentAt is absent', () {
    final recordedAt = DateTime(2026, 10, 6, 18, 30);
    final item = expense(createdAt: recordedAt);

    expect(item.effectiveSpentAt, recordedAt);
  });

  test('spentAt is used independently from the recorded time', () {
    final item = expense(
      createdAt: DateTime(2026, 10, 6, 18, 30),
      spentAt: DateTime(2026, 10, 3, 18, 30),
    );

    expect(item.effectiveSpentAt, DateTime(2026, 10, 3, 18, 30));
    expect(item.createdAt, DateTime(2026, 10, 6, 18, 30));
  });

  test('period filtering uses spentAt with a half-open end boundary', () {
    final start = DateTime(2026, 9, 25);
    final end = DateTime(2026, 10, 25);
    final atStart = expense(createdAt: DateTime(2026, 10, 6), spentAt: start);
    final inside = expense(
      createdAt: DateTime(2026, 10, 6),
      spentAt: DateTime(2026, 10, 10),
    );
    final atEnd = expense(createdAt: DateTime(2026, 10, 6), spentAt: end);

    final result = BudgetHistoryService.filterExpensesForPeriod(
      expenses: [atStart, inside, atEnd],
      start: start,
      end: end,
    );

    expect(result, [atStart, inside]);
  });

  test('a late entry is assigned by spentAt rather than createdAt', () {
    final lateEntry = expense(
      createdAt: DateTime(2026, 10, 26),
      spentAt: DateTime(2026, 10, 24),
    );

    final previousPeriod = BudgetHistoryService.filterExpensesForPeriod(
      expenses: [lateEntry],
      start: DateTime(2026, 9, 25),
      end: DateTime(2026, 10, 25),
    );
    final currentPeriod = BudgetHistoryService.filterExpensesForPeriod(
      expenses: [lateEntry],
      start: DateTime(2026, 10, 25),
      end: DateTime(2026, 11, 25),
    );

    expect(previousPeriod, [lateEntry]);
    expect(currentPeriod, isEmpty);
  });
}
