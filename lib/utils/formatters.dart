// Helper functions for formatting dates and currency.

import 'package:intl/intl.dart';

// Format a DateTime to a readable date string e.g. "May 26, 2026"
String formatDate(DateTime date) {
  return DateFormat('MMM dd, yyyy').format(date);
}

// Format a DateTime to show just the month and year e.g. "May 2026"
String formatMonthYear(DateTime date) {
  return DateFormat('MMMM yyyy').format(date);
}

// Format a number as currency e.g. 1234.5 → "₹1,234.50"
String formatCurrency(double amount) {
  final formatter = NumberFormat.currency(symbol: '₹', decimalDigits: 2);
  return formatter.format(amount);
}
