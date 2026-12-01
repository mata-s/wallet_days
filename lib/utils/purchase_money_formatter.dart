import 'package:intl/intl.dart';

String formatPurchaseMoney(String languageCode, int amount) {
  if (languageCode == 'ja') {
    return '¥${NumberFormat('#,###').format(amount)}';
  }
  return NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 2,
  ).format(amount / 100);
}
