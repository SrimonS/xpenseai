// DatabaseHelper handles all data storage.
// On Android/iOS → uses SQLite (sqflite) for permanent storage.
// On Web (Chrome) → uses in-memory storage (data resets on refresh, for testing only).

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/expense.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  // SQLite database (used on Android/iOS only)
  static Database? _database;

  // In-memory storage for web (temporary, resets on refresh)
  final List<Map<String, dynamic>> _webStorage = [];
  int _webIdCounter = 1;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'expenses.db');
    return await openDatabase(path, version: 1, onCreate: _createTable);
  }

  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE expenses (
        id       INTEGER PRIMARY KEY AUTOINCREMENT,
        title    TEXT    NOT NULL,
        amount   REAL    NOT NULL,
        category TEXT    NOT NULL,
        note     TEXT,
        date     INTEGER NOT NULL
      )
    ''');
  }

  // ─── INSERT ─────────────────────────────────────────────────────────────────

  Future<int> insertExpense(Expense expense) async {
    if (kIsWeb) {
      // Web: add to in-memory list
      final map = expense.toMap();
      map['id'] = _webIdCounter++;
      _webStorage.add(map);
      return map['id'];
    }
    final db = await database;
    return await db.insert('expenses', expense.toMap());
  }

  // ─── READ ALL ────────────────────────────────────────────────────────────────

  Future<List<Expense>> getAllExpenses() async {
    if (kIsWeb) {
      // Web: return from memory, newest first
      final sorted = List<Map<String, dynamic>>.from(_webStorage)
        ..sort((a, b) => (b['date'] as int).compareTo(a['date'] as int));
      return sorted.map((map) => Expense.fromMap(map)).toList();
    }
    final db = await database;
    final maps = await db.query('expenses', orderBy: 'date DESC');
    return maps.map((map) => Expense.fromMap(map)).toList();
  }

  // ─── UPDATE ──────────────────────────────────────────────────────────────────

  Future<int> updateExpense(Expense expense) async {
    if (kIsWeb) {
      final index = _webStorage.indexWhere((m) => m['id'] == expense.id);
      if (index != -1) {
        _webStorage[index] = expense.toMap();
        _webStorage[index]['id'] = expense.id;
      }
      return 1;
    }
    final db = await database;
    return await db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  // ─── DELETE ──────────────────────────────────────────────────────────────────

  Future<int> deleteExpense(int id) async {
    if (kIsWeb) {
      _webStorage.removeWhere((m) => m['id'] == id);
      return 1;
    }
    final db = await database;
    return await db.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  // ─── TOTALS ──────────────────────────────────────────────────────────────────

  Future<double> getTotalExpenses() async {
    final expenses = await getAllExpenses();
    double total = 0.0;
    for (final e in expenses) {
      total += e.amount;
    }
    return total;
  }

  Future<Map<String, double>> getTotalByCategory() async {
    final expenses = await getAllExpenses();
    final Map<String, double> totals = {};
    for (final e in expenses) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }
    return totals;
  }
}
