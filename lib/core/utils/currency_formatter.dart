import 'package:intl/intl.dart';

/// Formats INR currency amounts using Indian numbering grouping (e.g. ₹1,200).
abstract final class CurrencyFormatter {
  static final NumberFormat _inrFormat = NumberFormat.decimalPattern('en_IN');

  static String formatInr(num amount) {
    return '₹${_inrFormat.format(amount.round())}';
  }
}
