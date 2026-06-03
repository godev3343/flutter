// lib/features/leaderboard/data/leaderboard_repository.dart
//
// Тонкая обёртка над dio. Эндпоинты 1:1 с ../frontend/src/features/leaderboard/api.ts:
//   GET /api/leaderboard           — глобальный рейтинг
//   GET /api/leaderboard/friends   — рейтинг среди друзей
//   query `offset` (опц.) — LimitOffsetPagination.
//
// NB: пути БЕЗ trailing slash (social/urls.py) — иначе 404.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'leaderboard_models.dart';

class LeaderboardRepository {
  LeaderboardRepository(this._dio);

  final Dio _dio;

  /// Рейтинг. `friends=true` → /api/leaderboard/friends, иначе глобальный.
  /// `offset` — значение query-param `offset` из next-URL (LimitOffset).
  Future<LeaderboardPage> fetchLeaderboard({
    required bool friends,
    int? offset,
  }) async {
    final path = friends ? '/api/leaderboard/friends' : '/api/leaderboard';
    final res = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: offset != null ? {'offset': offset} : null,
    );
    return LeaderboardPage.fromJson(res.data!);
  }
}

final leaderboardRepositoryProvider = Provider<LeaderboardRepository>((ref) {
  return LeaderboardRepository(ref.watch(apiClientProvider).dio);
});

/// Извлекает `offset` из next-URL DRF LimitOffsetPagination.
/// Порт extractOffset из hooks.ts: searchParams.get('offset') с фолбэком
/// на regex `[?&]offset=(\d+)`.
int? extractOffset(String? url) {
  if (url == null || url.isEmpty) return null;
  final fromQuery = Uri.tryParse(url)?.queryParameters['offset'];
  if (fromQuery != null) return int.tryParse(fromQuery);
  final m = RegExp(r'[?&]offset=(\d+)').firstMatch(url);
  return m != null ? int.tryParse(m.group(1)!) : null;
}
