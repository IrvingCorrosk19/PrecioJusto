class AppConfig {
  // Cambia esto en una sola parte
  static const String baseUrl = ''; // Ej: 'https://tu-backend.com' (sin trailing slash)
  static const String apiKey = ''; // Ej: 'abc123'

  // Deshabilita backend si no está configurado
  static bool get isEnabled {
    return baseUrl.isNotEmpty && 
           apiKey.isNotEmpty && 
           baseUrl.startsWith('http') &&
           !baseUrl.contains('TU_BACKEND');
  }
}

