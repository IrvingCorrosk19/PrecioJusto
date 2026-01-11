import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:presupuesto/domain/services/price_alert_service.dart';

class NotificationService {
  static final NotificationService instance = NotificationService._internal();
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// Inicializa el servicio de notificaciones
  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Solicitar permisos en Android 13+
    if (await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission() ?? false) {
      _initialized = true;
    } else {
      _initialized = true; // Continuar aunque no se otorguen permisos
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Navegar a la pantalla de precios cuando se toque la notificación
    // Esto se manejará desde el widget que escucha la app lifecycle
  }

  /// Muestra una notificación de precio bajo
  /// Usa el mensaje construido por PriceAlertService (más humano y honesto)
  Future<void> showPriceAlert({
    required String productName,
    required String supermarket,
    required String zone,
    required String message,
  }) async {
    if (!_initialized) await initialize();

    const androidDetails = AndroidNotificationDetails(
      'price_alerts',
      'Alertas de Precios',
      channelDescription: 'Notificaciones cuando un producto está más barato de lo normal',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Usar timestamp como ID para evitar duplicados
    final notificationId = DateTime.now().millisecondsSinceEpoch % 2147483647;

    await _notifications.show(
      notificationId,
      '💰 Ahorro detectado',
      message,
      notificationDetails,
    );
  }

  /// Verifica si hay notificaciones pendientes para un producto hoy
  /// (Para evitar spam: máximo 1 notificación por producto por día)
  Future<bool> hasNotifiedToday(String productName, String zone) async {
    // En MVP simple, guardamos en SharedPreferences las notificaciones del día
    // En producción, usaríamos una tabla de notificaciones enviadas
    // Por ahora, retornamos false (permitir notificación)
    // Esto se puede mejorar después
    return false;
  }

  /// Marca que se notificó sobre un producto hoy
  Future<void> markAsNotifiedToday(String productName, String zone) async {
    // En MVP simple, esto sería una marca en SharedPreferences
    // Por ahora, no hacer nada (MVP)
    // TODO: Implementar tracking de notificaciones enviadas
  }
}

