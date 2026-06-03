// lib/core/network/api_client.dart
//
// Единственная точка HTTP (CLAUDE.md: прямой http запрещён).
// Порт ../frontend/src/lib/api/client.ts:
//   - onRequest вешает Authorization: Bearer <access>;
//   - на 401 — single-flight refresh (пока один запрос обновляет токен,
//     остальные ждут тот же Future) и повтор исходного запроса один раз;
//   - провал refresh → чистим токены и пробрасываем ошибку (гард уведёт на /login).
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../storage/token_storage.dart';

/// Маркер, чтобы повторно отправленный после refresh запрос не зациклился.
const _retryFlag = 'x-retry';

class ApiClient {
  ApiClient(this._tokens) {
    dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        contentType: Headers.jsonContentType,
        // Сами решаем, что 401 — ошибка, которую обработает интерсептор.
        validateStatus: (code) => code != null && code >= 200 && code < 300,
      ),
    );

    // Голый dio без интерсепторов — для самого refresh-запроса (без рекурсии).
    _refreshDio = Dio(BaseOptions(
      baseUrl: AppConfig.apiUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: Headers.jsonContentType,
    ));

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _tokens.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final response = error.response;
          final request = error.requestOptions;

          final isUnauthorized = response?.statusCode == 401;
          final isRefreshCall = request.path.contains('/api/auth/refresh');
          final alreadyRetried = request.headers[_retryFlag] == '1';

          if (!isUnauthorized || isRefreshCall || alreadyRetried) {
            return handler.next(error);
          }

          final newAccess = await _performRefresh();
          if (newAccess == null) {
            await _tokens.clear();
            return handler.next(error);
          }

          // Повторяем исходный запрос с новым токеном (один раз).
          try {
            request.headers['Authorization'] = 'Bearer $newAccess';
            request.headers[_retryFlag] = '1';
            final retried = await dio.fetch<dynamic>(request);
            return handler.resolve(retried);
          } on DioException catch (e) {
            return handler.next(e);
          }
        },
      ),
    );
  }

  final TokenStorage _tokens;
  late final Dio dio;
  late final Dio _refreshDio;

  /// Single-flight: пока идёт обновление токена, остальные ждут этот Future.
  Future<String?>? _refreshInFlight;

  Future<String?> _performRefresh() {
    return _refreshInFlight ??= _doRefresh().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  Future<String?> _doRefresh() async {
    final refresh = await _tokens.readRefresh();
    if (refresh == null || refresh.isEmpty) return null;

    try {
      final res = await _refreshDio.post<Map<String, dynamic>>(
        '/api/auth/refresh',
        data: {'refresh': refresh},
      );
      final data = res.data;
      if (data == null) return null;

      final access = data['access'] as String?;
      if (access == null || access.isEmpty) return null;

      _tokens.accessToken = access;
      // Бэк ротирует refresh — сохраняем новый, если пришёл.
      final rotated = data['refresh'] as String?;
      if (rotated != null && rotated.isNotEmpty) {
        await _tokens.writeRefresh(rotated);
      }
      return access;
    } on DioException {
      return null;
    }
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(tokenStorageProvider));
});
