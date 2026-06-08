import 'package:shared_preferences/shared_preferences.dart';

import '../constants/storage_keys.dart';

class LocalStorageService {
  LocalStorageService(this._prefs);

  final SharedPreferences _prefs;

  Future<bool> getOnboardingCompleted() async {
    try {
      return _prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
    } catch (e) {
      throw LocalStorageException('Failed to read onboarding status', e);
    }
  }

  Future<void> setOnboardingCompleted(bool value) async {
    try {
      await _prefs.setBool(StorageKeys.onboardingCompleted, value);
    } catch (e) {
      throw LocalStorageException('Failed to save onboarding status', e);
    }
  }

  Future<bool> getSubscriptionActive() async {
    try {
      return _prefs.getBool(StorageKeys.subscriptionActive) ?? false;
    } catch (e) {
      throw LocalStorageException('Failed to read subscription status', e);
    }
  }

  Future<void> setSubscriptionActive(bool value) async {
    try {
      await _prefs.setBool(StorageKeys.subscriptionActive, value);
    } catch (e) {
      throw LocalStorageException('Failed to save subscription status', e);
    }
  }

  Future<void> clearSubscription() async {
    try {
      await _prefs.remove(StorageKeys.subscriptionActive);
    } catch (e) {
      throw LocalStorageException('Failed to clear subscription', e);
    }
  }

  Future<void> clearOnboarding() async {
    try {
      await _prefs.remove(StorageKeys.onboardingCompleted);
    } catch (e) {
      throw LocalStorageException('Failed to clear onboarding status', e);
    }
  }

  Future<void> clearAllUserData() async {
    try {
      await Future.wait([
        _prefs.remove(StorageKeys.onboardingCompleted),
        _prefs.remove(StorageKeys.subscriptionActive),
      ]);
    } catch (e) {
      throw LocalStorageException('Failed to clear user data', e);
    }
  }
}

class LocalStorageException implements Exception {
  LocalStorageException(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => 'LocalStorageException: $message';
}
