import 'package:presupuesto/core/config/app_config.dart';
import 'package:presupuesto/data/remote/remote_price_api.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';

class PriceSyncService {
  final ProductPriceRepository _repo;
  final RemotePriceApi _api;

  PriceSyncService(this._repo)
      : _api = RemotePriceApi(
          baseUrl: AppConfig.baseUrl,
          apiKey: AppConfig.apiKey,
        );

  /// Intenta sincronizar los últimos pendientes.
  /// No lanza error hacia la UI (MVP). Falla silencioso.
  Future<void> syncPending({int limit = 30}) async {
    // Si el backend no está configurado, no intentar sincronizar
    if (!AppConfig.isEnabled) return;
    
    try {
      final pending = await _repo.getPendingToSync(limit: limit);
      if (pending.isEmpty) return;

      for (final row in pending) {
        final localId = row['id'] as int;

        final productName = row['product_name'] as String;
        final price = (row['price'] as num).toDouble();
        final supermarket = row['supermarket'] as String;
        final zone = row['location'] as String; // tu campo se llama location
        final observedAt = row['date'] as String; // yyyy-MM-dd

        await _api.postPrice(
          productName: productName,
          price: price,
          supermarket: supermarket,
          zone: zone,
          observedAt: observedAt,
        );

        // MVP: no esperamos server_id (endpoint actual no lo devuelve)
        await _repo.markSynced(localId);
      }
    } catch (_) {
      // MVP: fail silently
      return;
    }
  }

  Future<Map<String, dynamic>?> getSocialStatsRemote({
    required String productName,
    required String zone,
  }) async {
    // Si el backend no está configurado, retornar null
    if (!AppConfig.isEnabled) return null;
    
    return _api.getSocialStats(productName: productName, zone: zone);
  }
}

