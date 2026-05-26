import 'secure_storage.dart';

class TokenStorage {
  final SecureStorage _secureStorage;
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';

  TokenStorage({SecureStorage? secureStorage})
      : _secureStorage = secureStorage ?? SecureStorage();

  Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(_accessTokenKey, token);
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(_accessTokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _secureStorage.write(_refreshTokenKey, token);
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(_refreshTokenKey);
  }

  Future<void> clearTokens() async {
    await _secureStorage.delete(_accessTokenKey);
    await _secureStorage.delete(_refreshTokenKey);
  }
}
