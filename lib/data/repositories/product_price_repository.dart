import 'package:presupuesto/core/database/database_helper.dart';
import 'package:presupuesto/data/models/product_price.dart';

class ProductPriceRepository {
  final _dbHelper = DatabaseHelper.instance;

  Future<int> insert(ProductPrice price) async {
    final db = await _dbHelper.database;
    return await db.insert(
      'product_prices',
      price.toMap(),
    );
  }

  Future<List<ProductPrice>> searchByProduct(String query) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'product_prices',
      where: 'LOWER(product_name) LIKE ?',
      whereArgs: ['%${query.toLowerCase()}%'],
      orderBy: 'price ASC',
    );

    return result.map((e) => ProductPrice.fromMap(e)).toList();
  }

  Future<List<ProductPrice>> getByExactProduct(String productName) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      'product_prices',
      where: 'LOWER(product_name) = LOWER(?)',
      whereArgs: [productName],
      orderBy: 'price ASC, date DESC',
    );

    return result.map((e) => ProductPrice.fromMap(e)).toList();
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'product_prices',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, dynamic>?> getSocialStats({
    required String productName,
    required String zone,
  }) async {
    final db = await _dbHelper.database;

    // Primero obtener estadísticas generales
    final statsResult = await db.rawQuery(
      '''
      SELECT 
        COUNT(*) as total_reports,
        AVG(price) as avg_price,
        MIN(price) as min_price,
        MAX(price) - MIN(price) as potential_saving
      FROM product_prices
      WHERE LOWER(product_name) = LOWER(?)
        AND LOWER(location) LIKE LOWER(?)
      ''',
      [productName, '%$zone%'],
    );

    if (statsResult.isEmpty || statsResult.first['total_reports'] == 0) {
      return null;
    }

    // Luego obtener el supermercado con el precio más bajo
    final cheapestResult = await db.rawQuery(
      '''
      SELECT supermarket
      FROM product_prices
      WHERE LOWER(product_name) = LOWER(?)
        AND LOWER(location) LIKE LOWER(?)
        AND price = (
          SELECT MIN(price)
          FROM product_prices
          WHERE LOWER(product_name) = LOWER(?)
            AND LOWER(location) LIKE LOWER(?)
        )
      LIMIT 1
      ''',
      [productName, '%$zone%', productName, '%$zone%'],
    );

    final potentialSaving = (statsResult.first['potential_saving'] as num?)?.toDouble() ?? 0.0;

    return {
      'totalReports': statsResult.first['total_reports'],
      'avgPrice': statsResult.first['avg_price'],
      'minPrice': statsResult.first['min_price'],
      'potentialSaving': potentialSaving,
      'cheapestStore': cheapestResult.isNotEmpty
          ? cheapestResult.first['supermarket']
          : 'N/A',
    };
  }

  Future<void> markSynced(int localId, {String? serverId}) async {
    final db = await _dbHelper.database;
    await db.update(
      'product_prices',
      {'synced': 1, if (serverId != null) 'server_id': serverId},
      where: 'id = ?',
      whereArgs: [localId],
    );
  }

  Future<List<Map<String, dynamic>>> getPendingToSync({int limit = 50}) async {
    final db = await _dbHelper.database;
    return db.query(
      'product_prices',
      where: 'synced = ?',
      whereArgs: [0],
      orderBy: 'date DESC',
      limit: limit,
    );
  }

  Future<List<Map<String, dynamic>>> getRankingByProductAndZone({
    required String productName,
    required String zone,
  }) async {
    final db = await _dbHelper.database;

    final result = await db.rawQuery(
      '''
      SELECT 
        supermarket,
        MIN(price) as min_price,
        COUNT(*) as reports
      FROM product_prices
      WHERE LOWER(product_name) = LOWER(?)
        AND LOWER(location) LIKE LOWER(?)
      GROUP BY supermarket
      ORDER BY min_price ASC
      ''',
      [productName, '%$zone%'],
    );

    return result;
  }

  /// Obtiene ranking de supermercados por zona (promedio de precios)
  Future<List<Map<String, dynamic>>> getZoneRanking({
    required String zone,
  }) async {
    final db = await _dbHelper.database;

    final result = await db.rawQuery(
      '''
      SELECT 
        supermarket,
        COUNT(*) as reports,
        AVG(price) as avg_price
      FROM product_prices
      WHERE LOWER(location) LIKE LOWER(?)
      GROUP BY supermarket
      HAVING COUNT(*) >= 3
      ORDER BY avg_price ASC
      ''',
      ['%$zone%'],
    );

    return result;
  }

  /// Obtiene productos con alta variación de precio en la zona
  /// Útil para sugerir productos a vigilar
  Future<List<Map<String, dynamic>>> getHighVarianceProducts({
    required String zone,
  }) async {
    final db = await _dbHelper.database;

    final result = await db.rawQuery(
      '''
      SELECT 
        product_name,
        MIN(price) as min_price,
        MAX(price) as max_price,
        COUNT(*) as reports
      FROM product_prices
      WHERE LOWER(location) LIKE LOWER(?)
      GROUP BY product_name
      HAVING COUNT(*) >= 3
         AND (MAX(price) - MIN(price)) / MIN(price) >= 0.20
      ORDER BY reports DESC
      LIMIT 5
      ''',
      ['%$zone%'],
    );

    return result;
  }
}

