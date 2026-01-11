import 'package:presupuesto/core/database/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class MonthlySavingsRepository {
  final _dbHelper = DatabaseHelper.instance;

  /// Guarda o actualiza el ahorro mensual calculado
  Future<void> upsert({
    required String yearMonth,
    required double amount,
  }) async {
    final db = await _dbHelper.database;

    await db.insert(
      'monthly_savings',
      {
        'year_month': yearMonth,
        'amount': amount,
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Obtiene todo el historial de ahorros mensuales
  Future<List<Map<String, dynamic>>> getAll() async {
    final db = await _dbHelper.database;

    return await db.query(
      'monthly_savings',
      orderBy: 'year_month ASC',
    );
  }
}

