/// Servicio que interpreta datos de ranking por zona
/// No calcula SQL, solo traduce datos → significado
class ZoneRankingService {
  /// Construye un ranking legible desde datos crudos de la BD
  List<Map<String, dynamic>> buildRanking(
    List<Map<String, dynamic>> raw,
  ) {
    return raw.map((e) {
      return {
        'supermarket': e['supermarket'] as String,
        'avgPrice': (e['avg_price'] as num).toDouble(),
        'reports': e['reports'] as int,
      };
    }).toList();
  }
}

