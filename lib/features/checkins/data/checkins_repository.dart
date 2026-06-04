// lib/features/checkins/data/checkins_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/checkins/api.ts:
//   POST   /api/checkins/             — создать чек-ин (geo + фото + коммент)
//   GET    /api/feed/          — лента чек-инов друзей (cursor pagination)
//   GET    /api/checkins/me/   — мои чек-ины (cursor pagination)
//   POST   /api/checkins/{id}/like/   — лайк
//   DELETE /api/checkins/{id}/like/   — анлайк
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'checkin_create_models.dart';
import 'checkin_models.dart';

class CheckinsRepository {
  CheckinsRepository(this._dio);

  final Dio _dio;

  /// Создать чек-ин. Бэк (CheckInCreateSerializer) ждёт `latitude`/`longitude`
  /// (НЕ lat/lng) и `place_id` числом. `comment` — '' если пусто. `photo_key` —
  /// R2-ключ из media-пайплайна (null = без фото). На photo_not_ready/photo_not_found
  /// бэк отвечает 400 с {code} — обрабатывает вызывающий.
  Future<CreateCheckinResult> createCheckin({
    required String placeId,
    required double lat,
    required double lng,
    String? photoKey,
    String? comment,
  }) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/checkins/',
      data: {
        'place_id': int.tryParse(placeId) ?? placeId,
        'latitude': lat,
        'longitude': lng,
        'photo_key': photoKey,
        'comment': comment ?? '',
      },
    );
    return CreateCheckinResult.fromJson(res.data!);
  }

  /// Лента чек-инов друзей. `cursor` — значение query-param `cursor` из next-URL.
  Future<CheckinsPage> fetchFeed([String? cursor]) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/feed/',
      queryParameters: cursor != null ? {'cursor': cursor} : null,
    );
    return CheckinsPage.fromJson(res.data!);
  }

  /// Мои чек-ины. `cursor` — значение query-param `cursor` из next-URL.
  Future<CheckinsPage> fetchMyCheckins([String? cursor]) async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/checkins/me/',
      queryParameters: cursor != null ? {'cursor': cursor} : null,
    );
    return CheckinsPage.fromJson(res.data!);
  }

  Future<void> like(String id) => _dio.post<void>('/api/checkins/$id/like/');

  Future<void> unlike(String id) =>
      _dio.delete<void>('/api/checkins/$id/like/');
}

final checkinsRepositoryProvider = Provider<CheckinsRepository>((ref) {
  return CheckinsRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает `cursor` из абсолютного URL DRF-курсорной пагинации.
/// Порт ../frontend/src/features/checkins/cursor.ts.
String? extractCursor(String? url) {
  if (url == null || url.isEmpty) return null;
  return Uri.tryParse(url)?.queryParameters['cursor'];
}
