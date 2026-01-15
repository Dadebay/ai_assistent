import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyIsSubscribed = 'is_subscribed';
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  bool get isSubscribed => _prefs.getBool(_keyIsSubscribed) ?? false;

  Future<void> setSubscribed(bool value) async {
    await _prefs.setBool(_keyIsSubscribed, value);
  }
  
  // Method to reset for testing references
  Future<void> clear() async {
    await _prefs.clear();
  }
}

final storageService = StorageService();
