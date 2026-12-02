import 'package:shared_preferences/shared_preferences.dart';

class ActivityStorage {
  static const String _iosAuthorizationRequestedKey =
      'activity_ios_health_authorization_requested';

  final SharedPreferences prefs;

  ActivityStorage(this.prefs);

  // ======================================================
  // IOS HEALTH AUTHORIZATION
  // ======================================================

  /// Apple Health authorization prosesinin
  /// tətbiq tərəfindən tamamlandığını göstərir.
  ///
  /// Bu dəyər Health məlumatlarına real oxuma
  /// icazəsinin verildiyini təsdiqləmir.
  bool hasRequestedIOSHealthAuthorization() {
    return prefs.getBool(_iosAuthorizationRequestedKey) ?? false;
  }

  /// İlkin Health authorization sorğusunun
  /// tamamlanmasını yadda saxlayır.
  Future<void> markIOSHealthAuthorizationRequested() async {
    await prefs.setBool(_iosAuthorizationRequestedKey, true);
  }

  /// Lokal authorization vəziyyətini sıfırlayır.
  ///
  /// Bu metod iOS sistemindəki HealthKit
  /// icazələrini dəyişmir.
  Future<void> clearIOSHealthAuthorization() async {
    await prefs.remove(_iosAuthorizationRequestedKey);
  }
}
