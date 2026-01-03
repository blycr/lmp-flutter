import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const _keyToken = 'auth_token';
  static const _keyExpires = 'expires_at';
  static const _secure = FlutterSecureStorage();

  static Future<void> saveToken(String token, DateTime expiresAt) async {
    await _secure.write(key: _keyToken, value: token);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyExpires, expiresAt.millisecondsSinceEpoch);
  }

  static Future<(String?, DateTime?)> loadToken() async {
    final token = await _secure.read(key: _keyToken);
    final prefs = await SharedPreferences.getInstance();
    final expiresMillis = prefs.getInt(_keyExpires);
    final expiresAt = expiresMillis != null ? DateTime.fromMillisecondsSinceEpoch(expiresMillis) : null;
    return (token, expiresAt);
  }

  static Future<void> clear() async {
    await _secure.delete(key: _keyToken);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyExpires);
  }
}

