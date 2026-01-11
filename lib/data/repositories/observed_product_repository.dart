import 'package:presupuesto/core/database/database_helper.dart';
import 'package:presupuesto/data/models/observed_product.dart';
import 'package:sqflite/sqflite.dart';

class ObservedProductRepository {
  final _dbHelper = DatabaseHelper.instance;

  /// Marca un producto como observado para recibir notificaciones
  Future<void> observeProduct({
    required String productName,
    required String zone,
  }) async {
    final db = await _dbHelper.database;

    await db.insert(
      'observed_products',
      {
        'product_name': productName.trim(),
        'zone': zone.trim(),
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  /// Obtiene todos los productos observados
  Future<List<ObservedProduct>> getAll() async {
    final db = await _dbHelper.database;

    final result = await db.query(
      'observed_products',
      orderBy: 'created_at DESC',
    );

    return result.map((e) => ObservedProduct.fromMap(e)).toList();
  }

  /// Elimina un producto observado
  Future<void> remove(int id) async {
    final db = await _dbHelper.database;

    await db.delete(
      'observed_products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Obtiene todos los productos observados por zona
  Future<List<ObservedProduct>> getByZone(String zone) async {
    final db = await _dbHelper.database;

    final result = await db.query(
      'observed_products',
      where: 'LOWER(zone) = LOWER(?)',
      whereArgs: [zone],
      orderBy: 'created_at DESC',
    );

    return result.map((e) => ObservedProduct.fromMap(e)).toList();
  }

  /// Verifica si un producto está siendo observado
  Future<bool> isObserved({
    required String productName,
    required String zone,
  }) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'observed_products',
      where: 'LOWER(product_name) = LOWER(?) AND LOWER(zone) = LOWER(?)',
      whereArgs: [productName.trim(), zone.trim()],
      limit: 1,
    );
    return result.isNotEmpty;
  }
}

