class ApiConfig {
  // TODO: Configurar estas variables según tu deployment
  // Por ahora puedes usar valores de prueba o dejar vacío para deshabilitar
  static const String baseUrl = ''; // Ej: 'https://tu-backend.com'
  static const String apiKey = ''; // Ej: 'abc123'

  static bool get isEnabled => baseUrl.isNotEmpty && apiKey.isNotEmpty;
}

