// lib/features/points/data/points_repository.dart
//
// Тонкая обёртка над dio. Эндпоинт 1:1 с ../frontend/src/features/points/api.ts:
//   GET /api/users/me/points  — история начислений (CursorPagination)
//   query `cursor` (опц.) + `limit` (опц., до 50 по ТЗ 9.3).
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'points_models.dart';

class PointsRepository {
  PointsRepository(this._dio);

  final Dio _dio;

  /// История поинтов. `cursor` — значение query-param `cursor` из next-URL.
  Future<PointsPage> fetchPointsTransactions({
    String? cursor,
    int? limit,
  }) async {
    final params = <String, dynamic>{};
    if (cursor != null) params['cursor'] = cursor;
    if (limit != null) params['limit'] = limit;
    final res = await _dio.get<Map<String, dynamic>>(
      '/api/users/me/points',
      queryParameters: params.isEmpty ? null : params,
    );
    return PointsPage.fromJson(res.data!);
  }
}

final pointsRepositoryProvider = Provider<PointsRepository>((ref) {
  return PointsRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает `cursor` из абсолютного URL DRF-курсорной пагинации
/// (как в checkins/cursor.ts).
String? extractPointsCursor(String? url) {
  if (url == null || url.isEmpty) return null;
  return Uri.tryParse(url)?.queryParameters['cursor'];
}
