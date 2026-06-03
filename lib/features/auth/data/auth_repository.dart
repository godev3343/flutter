// lib/features/auth/data/auth_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/auth/api.ts.
// Токены НЕ сохраняет — это делает AuthController (refresh → secure storage,
// access → в память). Здесь только сетевые вызовы и парсинг моделей.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/theme/app_colors.dart';
import 'auth_models.dart';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<TokenPair> login({
    required String email,
    required String password,
  }) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/auth/login',
      data: {'email': email, 'password': password},
    );
    return TokenPair.fromJson(res.data!);
  }

  /// Регистрация — бэк отдаёт только {detail}, без токенов.
  /// Дальше юзер подтверждает email и логинится.
  Future<void> register({
    required String email,
    required String firstName,
    required String password,
  }) async {
    await _dio.post<Map<String, dynamic>>(
      '/api/auth/register',
      data: {'email': email, 'first_name': firstName, 'password': password},
    );
  }

  Future<GoogleAuthResponse> loginWithGoogle(String idToken) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/auth/google',
      data: {'id_token': idToken},
    );
    return GoogleAuthResponse.fromJson(res.data!);
  }

  /// Восстановление сессии: refresh → новая пара токенов.
  Future<TokenPair> refresh(String refreshToken) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/auth/refresh',
      data: {'refresh': refreshToken},
    );
    return TokenPair.fromJson(res.data!);
  }

  Future<User> fetchMe() async {
    final res = await _dio.get<Map<String, dynamic>>('/api/users/me');
    return User.fromJson(res.data!);
  }

  Future<User> submitOnboarding({
    required String displayName,
    required String bio,
    required bool consent,
  }) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/users/me/onboarding',
      // consent — обязательное поле на бэке, шлём как есть.
      data: {'display_name': displayName, 'bio': bio, 'consent': consent},
    );
    return User.fromJson(res.data!);
  }

  /// Сохраняет AI-предпочтения (step 2 онбординга / редактор профиля).
  /// Порт updatePreferences из ../frontend/src/features/auth/api.ts:
  ///   PUT /api/users/me/preferences  body { preferred_vibes: string[], ai_context }
  /// Эндпоинт отдаёт МИНИМАЛЬНЫЙ shape ({preferred_vibes, ai_context}) — как и
  /// на вебе, поэтому за полным юзером сразу идём в fetchMe().
  /// [preferredVibes] сериализуем по имени enum (calm/active/...), что совпадает
  /// с VIBE_TAGS на бэке/фронте.
  Future<User> updatePreferences({
    required List<Vibe> preferredVibes,
    required String aiContext,
  }) async {
    await _dio.put<Map<String, dynamic>>(
      '/api/users/me/preferences',
      data: {
        'preferred_vibes': preferredVibes.map((v) => v.name).toList(),
        'ai_context': aiContext,
      },
    );
    return fetchMe();
  }

  Future<void> requestEmailVerification(String email) =>
      _dio.post<void>('/api/auth/email/verify/request', data: {'email': email});

  Future<void> confirmEmailVerification({
    required String email,
    required String code,
  }) =>
      _dio.post<void>('/api/auth/email/verify/confirm',
          data: {'email': email, 'code': code});

  Future<void> requestPasswordReset(String email) =>
      _dio.post<void>('/api/auth/password/reset/request',
          data: {'email': email});

  Future<void> confirmPasswordReset({
    required String token,
    required String password,
  }) =>
      _dio.post<void>('/api/auth/password/reset/confirm',
          data: {'token': token, 'password': password});
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(apiClientProvider).dio);
});
