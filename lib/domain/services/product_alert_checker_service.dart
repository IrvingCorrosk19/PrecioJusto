import 'package:presupuesto/data/repositories/observed_product_repository.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/domain/services/notification_service.dart';
import 'package:presupuesto/domain/services/price_alert_service.dart';

/// Servicio que verifica si hay alertas de precio para productos observados
class ProductAlertCheckerService {
  final ObservedProductRepository _observedRepo;
  final ProductPriceRepository _priceRepo;
  final NotificationService _notificationService;

  ProductAlertCheckerService({
    required ObservedProductRepository observedRepo,
    required ProductPriceRepository priceRepo,
    NotificationService? notificationService,
  })  : _observedRepo = observedRepo,
        _priceRepo = priceRepo,
        _notificationService = notificationService ?? NotificationService.instance;

  /// Verifica si el último precio agregado dispara alguna alerta
  Future<void> checkNewPrice({
    required String productName,
    required String zone,
    required double price,
  }) async {
    // Verificar si el producto está siendo observado
    final isObserved = await _observedRepo.isObserved(
      productName: productName,
      zone: zone,
    );

    if (!isObserved) return; // No está siendo observado, no notificar

    // Obtener estadísticas del producto en la zona
    final stats = await _priceRepo.getSocialStats(
      productName: productName,
      zone: zone,
    );

    if (stats == null) return; // No hay suficientes datos

    final avgPrice = (stats['avgPrice'] as num).toDouble();

    // Verificar si se debe notificar
    if (!PriceAlertService.shouldNotify(
      currentPrice: price,
      avgPrice: avgPrice,
    )) {
      return; // No hay descuento suficiente
    }

    // Verificar si ya se notificó hoy (evitar spam)
    final alreadyNotified = await _notificationService.hasNotifiedToday(
      productName,
      zone,
    );

    if (alreadyNotified) return; // Ya se notificó hoy

    // Obtener el supermercado del precio actual (último precio registrado)
    final recentPrices = await _priceRepo.searchByProduct(productName);
    final currentPriceData = recentPrices.firstWhere(
      (p) => p.price == price && p.location.toLowerCase().contains(zone.toLowerCase()),
      orElse: () => recentPrices.first,
    );

    // Construir mensaje humano usando PriceAlertService
    final message = PriceAlertService.buildMessage(
      productName: productName,
      supermarket: currentPriceData.supermarket,
      currentPrice: price,
      avgPrice: avgPrice,
    );

    // Mostrar notificación con mensaje construido
    await _notificationService.showPriceAlert(
      productName: productName,
      supermarket: currentPriceData.supermarket,
      zone: zone,
      message: message,
    );

    // Marcar como notificado hoy
    await _notificationService.markAsNotifiedToday(productName, zone);
  }

  /// Verifica todos los productos observados en busca de ofertas
  /// (Útil cuando se abre la app o se sincroniza)
  Future<void> checkAllObservedProducts(String zone) async {
    final observed = await _observedRepo.getByZone(zone);

    for (final item in observed) {
      final productName = item.productName;

      // Obtener estadísticas del producto
      final stats = await _priceRepo.getSocialStats(
        productName: productName,
        zone: zone,
      );

      if (stats == null) continue;

      // Obtener el precio más reciente
      final recentPrices = await _priceRepo.searchByProduct(productName);
      final zonePrices = recentPrices
          .where((p) => p.location.toLowerCase().contains(zone.toLowerCase()))
          .toList();

      if (zonePrices.isEmpty) continue;

      final latestPrice = zonePrices.first.price;
      final avgPrice = (stats['avgPrice'] as num).toDouble();

      // Verificar si se debe notificar
      if (PriceAlertService.shouldNotify(
        currentPrice: latestPrice,
        avgPrice: avgPrice,
      )) {
        final alreadyNotified = await _notificationService.hasNotifiedToday(
          productName,
          zone,
        );

        if (alreadyNotified) continue;

        // Construir mensaje humano
        final message = PriceAlertService.buildMessage(
          productName: productName,
          supermarket: zonePrices.first.supermarket,
          currentPrice: latestPrice,
          avgPrice: avgPrice,
        );

        await _notificationService.showPriceAlert(
          productName: productName,
          supermarket: zonePrices.first.supermarket,
          zone: zone,
          message: message,
        );

        await _notificationService.markAsNotifiedToday(productName, zone);
      }
    }
  }
}

