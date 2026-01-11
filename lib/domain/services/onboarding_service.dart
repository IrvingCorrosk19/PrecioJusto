import 'package:shared_preferences/shared_preferences.dart';

class OnboardingService {
  static const _onboardingCompletedKey = 'onboarding_completed';
  static const _userZoneKey = 'user_zone';

  Future<bool> isCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingCompletedKey) ?? false;
  }

  Future<void> complete({required String zone}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingCompletedKey, true);
    await prefs.setString(_userZoneKey, zone);
  }

  Future<String?> getZone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userZoneKey);
  }
}

