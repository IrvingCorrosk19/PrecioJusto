import 'package:shared_preferences/shared_preferences.dart';
import 'package:presupuesto/domain/services/onboarding_service.dart';

class UserPreferencesService {
  final _onboardingService = OnboardingService();

  Future<void> saveZone(String zone) async {
    // Usa la misma clave que OnboardingService para mantener consistencia
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_zone', zone.trim());
  }

  Future<String?> getZone() async {
    // Usa OnboardingService para obtener la zona (misma clave)
    return await _onboardingService.getZone();
  }

  Future<bool> hasZone() async {
    final zone = await getZone();
    return zone != null && zone.isNotEmpty;
  }
}

