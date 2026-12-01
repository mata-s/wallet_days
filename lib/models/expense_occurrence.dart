import 'package:isar_community/isar.dart';

part 'expense_occurrence.g.dart';

/// Expenseの既存スキーマを変更せず、実際に支出した日時だけを保持する。
/// idは対応するExpense.idと同じ値を使用する。
@collection
class ExpenseOccurrence {
  Id id = Isar.autoIncrement;

  late DateTime spentAt;
}
