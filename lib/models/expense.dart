// This is our Expense data model.
// Think of it as a blueprint for what one expense looks like.

class Expense {
  final int? id;         // unique ID (auto set by database)
  final String title;    // e.g. "Lunch"
  final double amount;   // e.g. 12.50
  final String category; // e.g. "Food"
  final String note;     // optional extra note
  final DateTime date;   // when the expense happened

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    this.note = '',
    required this.date,
  });

  // Convert Expense object → Map (so we can save it to the database)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'note': note,
      'date': date.millisecondsSinceEpoch, // store date as a number
    };
  }

  // Convert Map (from database) → Expense object
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      note: map['note'] ?? '',
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
    );
  }

  // Create a copy of this expense with some fields changed
  Expense copyWith({
    int? id,
    String? title,
    double? amount,
    String? category,
    String? note,
    DateTime? date,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      note: note ?? this.note,
      date: date ?? this.date,
    );
  }
}
