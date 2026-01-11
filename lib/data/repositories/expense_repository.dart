import 'package:presupuesto/core/database/database_helper.dart';
import 'package:presupuesto/data/models/expense.dart';

class ExpenseRepository {
  final _dbHelper = DatabaseHelper.instance;

  Future<int> insert(Expense expense) async {
    final db = await _dbHelper.database;
    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  Future<List<Expense>> getByMonth(String yearMonth) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'expenses',
      where: "strftime('%Y-%m', date) = ?",
      whereArgs: [yearMonth],
      orderBy: 'date DESC',
    );

    return result.map((e) => Expense.fromMap(e)).toList();
  }

  Future<double> getTotalByMonth(String yearMonth) async {
    final db = await _dbHelper.database;
    final result = await db.rawQuery(
      '''
      SELECT SUM(amount) as total 
      FROM expenses 
      WHERE strftime('%Y-%m', date) = ?
      ''',
      [yearMonth],
    );

    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

