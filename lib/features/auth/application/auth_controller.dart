// lib/features/auth/application/auth_controller.dart
//
// Состояние авторизации (≈ zustand authStore + AuthGate из веба).
// access — в памяти (TokenStorage), refresh — в secure storage.
// build() запускает bootstrap: восстановление сессии по refresh-токену.
import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/app_config.dart';
import '../../../core/storage/token_storage.dart';
import '../data/auth_models.dart';
import '../data/auth_repository.dart';

part 'auth_controller.g.dart';

/// Состояние сессии. loading — пока идёт bootstrap (показываем splash).
sealed class AuthState {
  const AuthState();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);
  final User user;
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  GoogleSignIn? _google;

  GoogleSignIn get _googleSignIn => _google ??= GoogleSignIn(
        serverClientId:
            AppConfig.googleClientId.isEmpty ? null : AppConfig.googleClientId,
        scopes: const ['email', 'profile'],
      );

  TokenStorage get _tokens => ref.read(tokenStorageProvider);
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  AuthState build() {
    // build обязан вернуть синхронно — восстановление гоним в фоне.
    Future.microtask(_bootstrap);
    return const AuthLoading();
  }

  /// Восстановление сессии по refresh-токену (порт AuthGate).
  Future<void> _bootstrap() async {
    final refresh = await _tokens.readRefresh();
    if (refresh == null || refresh.isEmpty) {
      state = const AuthUnauthenticated();
      return;
    }
    try {
      final pair = await _repo.refresh(refresh);
      await _persist(pair);
      final user = await _repo.fetchMe();
      state = AuthAuthenticated(user);
    } catch (_) {
      await _tokens.clear();
      state = const AuthUnauthenticated();
    }
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final pair = await _repo.login(email: email, password: password);
    await _persist(pair);
    final user = await _repo.fetchMe();
    state = AuthAuthenticated(user);
  }

  /// Google Sign-In → id_token → POST /api/auth/google.
  /// Возвращает false, если пользователь отменил вход.
  Future<bool> loginWithGoogle() async {
    final account = await _googleSignIn.signIn();
    if (account == null) return false; // отменили
    final auth = await account.authentication;
    final idToken = auth.idToken;
    if (idToken == null) {
      throw StateError('Google не вернул id_token');
    }
    final res = await _repo.loginWithGoogle(idToken);
    await _persist(TokenPair(access: res.access, refresh: res.refresh));
    final user = await _repo.fetchMe();
    state = AuthAuthenticated(user);
    return true;
  }

  Future<void> logout() async {
    await _tokens.clear();
    try {
      await _googleSignIn.signOut();
    } catch (_) {/* не критично */}
    state = const AuthUnauthenticated();
  }

  /// Перечитать профиль (после онбординга/смены настроек).
  Future<void> refreshMe() async {
    final user = await _repo.fetchMe();
    state = AuthAuthenticated(user);
  }

  Future<void> _persist(TokenPair pair) async {
    _tokens.accessToken = pair.access;
    await _tokens.writeRefresh(pair.refresh);
  }
}
