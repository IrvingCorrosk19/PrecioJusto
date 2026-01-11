/// Servicio que decide si un precio nuevo merece alertar al usuario
/// Usa reglas claras y éticas para no molestar innecesariamente
class PriceAlertService {
  /// Retorna true si el precio es suficientemente mejor que el promedio
  /// Regla: 15% o más de descuento para considerar notificar
  static bool shouldNotify({
    required double currentPrice,
    required double avgPrice,
  }) {
    if (avgPrice <= 0) return false;

    final discount = (avgPrice - currentPrice) / avgPrice;

    return discount >= 0.15; // 15% o más
  }

  /// Mensaje humano y honesto para la notificación
  static String buildMessage({
    required String productName,
    required String supermarket,
    required double currentPrice,
    required double avgPrice,
  }) {
    final percent = (((avgPrice - currentPrice) / avgPrice) * 100).round();

    return '💰 $productName está $percent% más barato en $supermarket '
           '(B/. ${currentPrice.toStringAsFixed(2)})';
  }

  /// Calcula el porcentaje de descuento (para uso interno)
  static double calculateDiscountPercentage({
    required double currentPrice,
    required double avgPrice,
  }) {
    if (avgPrice <= 0) return 0.0;

    return ((avgPrice - currentPrice) / avgPrice) * 100;
  }
}

