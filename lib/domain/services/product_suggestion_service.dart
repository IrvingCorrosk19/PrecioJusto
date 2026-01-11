/// Servicio que traduce datos de variación de precios en sugerencias humanas
/// No usa IA innecesaria, solo heurísticas simples + datos reales
class ProductSuggestionService {
  /// Construye sugerencias legibles desde datos crudos de la BD
  List<Map<String, dynamic>> buildSuggestions(
    List<Map<String, dynamic>> raw,
  ) {
    return raw.map((e) {
      final min = (e['min_price'] as num).toDouble();
      final max = (e['max_price'] as num).toDouble();

      final variation = ((max - min) / min * 100).round();

      return {
        'product': e['product_name'] as String,
        'variation': variation,
        'reports': e['reports'] as int,
      };
    }).toList();
  }
}

