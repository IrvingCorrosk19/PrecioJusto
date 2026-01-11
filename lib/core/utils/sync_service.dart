import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/data/remote/remote_price_api.dart';

class SyncService {
  final RemotePriceApi _api;
  final ProductPriceRepository _repository;

  SyncService(this._api) : _repository = ProductPriceRepository();

  /// Sincroniza un precio al servidor (fire-and-forget)
  Future<void> syncPrice({
    required int localId,
    required String productName,
    required double price,
    required String supermarket,
    required String zone,
    required String observedAt,
  }) async {
    try {
      await _api.postPrice(
        productName: productName,
        price: price,
        supermarket: supermarket,
        zone: zone,
        observedAt: observedAt,
      );

      // Marcar como sincronizado
      await _repository.markSynced(localId);
    } catch (e) {
      // Silenciosamente falla - se reintentará después
      // En producción podrías loguear esto
    }
  }

  /// Sincroniza todos los precios pendientes
  Future<void> syncPendingPrices() async {
    final pending = await _repository.getPendingToSync();

    for (final row in pending) {
      try {
        await _api.postPrice(
          productName: row['product_name'] as String,
          price: row['price'] as double,
          supermarket: row['supermarket'] as String,
          zone: row['location'] as String,
          observedAt: row['date'] as String,
        );

        await _repository.markSynced(row['id'] as int);
      } catch (e) {
        // Continúa con el siguiente
      }
    }
  }
}

