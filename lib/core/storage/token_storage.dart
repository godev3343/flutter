// lib/core/storage/token_storage.dart
//
// Хранение токенов (см. CLAUDE.md → Безопасность):
//   refresh → flutter_secure_storage (Keychain/Keystore, переживает рестарт);
//   access  → ТОЛЬКО в памяти (поле здесь), как in-memory zustand в вебе.
// Доступ к access идёт синхронно из dio-интерсептора, поэтому держим его полем.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  TokenStorage(this._secure);

  final FlutterSecureStorage _secure;

  static const _refreshKey = 'refresh_token';

  /// Access-токен живёт только в памяти процесса.
  String? accessToken;

  Future<String?> readRefresh() => _secure.read(key: _refreshKey);

  Future<void> writeRefresh(String token) =>
      _secure.write(key: _refreshKey, value: token);

  /// Полный логаут: забываем оба токена.
  Future<void> clear() async {
    accessToken = null;
    await _secure.delete(key: _refreshKey);
  }
}

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage(
    const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );
});
