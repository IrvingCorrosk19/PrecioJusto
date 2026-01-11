import 'package:presupuesto/data/repositories/observed_product_repository.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/domain/services/price_alert_service.dart';
import 'package:presupuesto/core/notifications/local_notification_service.dart';

class PriceMonitorService {
  final ObservedProductRepository _observedRepo;
  final ProductPriceRepository _priceRepo;

  PriceMonitorService(
    this._observedRepo,
    this._priceRepo,
  );

  /// Verifica todos los productos observados y notifica si hay precios bajos
  Future<void> checkPrices() async {
    final observed = await _observedRepo.getAll();

    for (final item in observed) {
      final stats = await _priceRepo.getSocialStats(
        productName: item.productName,
        zone: item.zone,
      );

      if (stats == null) continue;

      final minPrice = (stats['minPrice'] as num).toDouble();
      final avgPrice = (stats['avgPrice'] as num).toDouble();

      final shouldNotify = PriceAlertService.shouldNotify(
        currentPrice: minPrice,
        avgPrice: avgPrice,
      );

      if (!shouldNotify) continue;

      final cheapestStore = stats['cheapestStore'] as String;

      final message = PriceAlertService.buildMessage(
        productName: item.productName,
        supermarket: cheapestStore,
        currentPrice: minPrice,
        avgPrice: avgPrice,
      );

      await LocalNotificationService.show(
        title: 'Precio bajo detectado',
        body: message,
      );
    }
  }

  /// Verifica un producto específico después de agregar un nuevo precio
  Future<void> checkProductAfterPriceAdded({
    required String productName,
    required String zone,
    required double newPrice,
  }) async {
    // Verificar si el producto está siendo observado
    final isObserved = await _observedRepo.isObserved(
      productName: productName,
      zone: zone,
    );

    if (!isObserved) return; // No está siendo observado

    // Obtener estadísticas del producto
    final stats = await _priceRepo.getSocialStats(
      productName: productName,
      zone: zone,
    );

    if (stats == null) return; // No hay suficientes datos

    final avgPrice = (stats['avgPrice'] as num).toDouble();

    // Verificar si se debe notificar
    if (!PriceAlertService.shouldNotify(
      currentPrice: newPrice,
      avgPrice: avgPrice,
    )) {
      return; // No hay descuento suficiente
    }

    // Obtener el supermercado del precio actual
    final recentPrices = await _priceRepo.searchByProduct(productName);
    final currentPriceData = recentPrices.firstWhere(
      (p) =>
          p.price == newPrice &&
          p.location.toLowerCase().contains(zone.toLowerCase()),
      orElse: () => recentPrices.first,
    );

    // Construir mensaje
    final message = PriceAlertService.buildMessage(
      productName: productName,
      supermarket: currentPriceData.supermarket,
      currentPrice: newPrice,
      avgPrice: avgPrice,
    );

    // Mostrar notificación
    await LocalNotificationService.show(
      title: 'Precio bajo detectado',
      body: message,
    );
  }
}

