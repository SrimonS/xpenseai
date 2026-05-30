// App-wide constants — categories, colors, icons.
// Keeping them here means you only need to change one file if you want to add a category.

import 'package:flutter/material.dart';

// All available expense categories
const List<String> kCategories = [
  'Food',
  'Transport',
  'Shopping',
  'Health',
  'Entertainment',
  'Bills',
  'Education',
  'Other',
];

// Icon for each category
const Map<String, IconData> kCategoryIcons = {
  'Food':          Icons.restaurant,
  'Transport':     Icons.directions_car,
  'Shopping':      Icons.shopping_bag,
  'Health':        Icons.favorite,
  'Entertainment': Icons.movie,
  'Bills':         Icons.receipt_long,
  'Education':     Icons.school,
  'Other':         Icons.category,
};

// Color for each category
const Map<String, Color> kCategoryColors = {
  'Food':          Color(0xFFFF6B6B),
  'Transport':     Color(0xFF4ECDC4),
  'Shopping':      Color(0xFFFFE66D),
  'Health':        Color(0xFFFF8B94),
  'Entertainment': Color(0xFFA8E6CF),
  'Bills':         Color(0xFF6C63FF),
  'Education':     Color(0xFFFFD93D),
  'Other':         Color(0xFF95A5A6),
};

// App color palette
const Color kPrimaryColor   = Color(0xFF6C63FF);
const Color kAccentColor    = Color(0xFFFF6B6B);
const Color kBackgroundColor = Color(0xFFF8F9FA);
const Color kCardColor      = Colors.white;
