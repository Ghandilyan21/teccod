import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  static StorageService get to => _instance;
  late final FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String accessTokenKey = 's_s_at';
  static const String refreshTokenKey = 's_s_rt';

  StorageService._internal();

  Future<void> writeAccessToken(String value) async {
    await _storage.write(key: accessTokenKey, value: value);
  }

  Future<String?> readAccessToken() async {
    return await _storage.read(key: accessTokenKey);
  }

  Future<void> deleteAccessToken() async {
    await _storage.delete(key: accessTokenKey);
  }

  Future<void> writeRefreshToken(String value) async {
    await _storage.write(key: refreshTokenKey, value: value);
  }

  Future<String?> readRefreshToken() async {
    return await _storage.read(key: refreshTokenKey);
  }

  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: refreshTokenKey);
  }
}
