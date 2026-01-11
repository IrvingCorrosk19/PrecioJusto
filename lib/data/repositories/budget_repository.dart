import 'package:sqflite/sqflite.dart';
import 'package:presupuesto/core/database/database_helper.dart';
import 'package:presupuesto/data/models/budget.dart';

class BudgetRepository {
  final _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Budget budget) async {
    final db = await _dbHelper.database;
    return await db.insert(
      'budgets',
      budget.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Budget?> getByMonthYear(int month, int year) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'budgets',
      where: 'month = ? AND year = ?',
      whereArgs: [month, year],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return Budget.fromMap(result.first);
  }

  Future<int> update(Budget budget) async {
    final db = await _dbHelper.database;
    return await db.update(
      'budgets',
      budget.toMap(),
      where: 'id = ?',
      whereArgs: [budget.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'budgets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

