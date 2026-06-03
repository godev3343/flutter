// lib/features/leaderboard/data/leaderboard_models.dart
//
// Модели лидерборда. Порт ../frontend/src/features/leaderboard/schemas.ts.
//
// Бэк (apps/social) отдаёт `public_name` (computed) и `avatar_url` (может быть
// null) — нормализуем в display_name/'' как во friends/schemas (transform).
// status переиспользуем из auth_models (UserStatus). Пагинация —
// LimitOffsetPagination (offset в next-URL), модель страницы плоская.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../auth/data/auth_models.dart';

part 'leaderboard_models.freezed.dart';
part 'leaderboard_models.g.dart';

/// Строка рейтинга. После нормализации:
///   display_name = display_name ?? public_name ?? '';
///   avatar_url   = avatar_url ?? '';
///   points       = points ?? 0;
///   status       = status ?? null.
@freezed
class LeaderboardRow with _$LeaderboardRow {
  const factory LeaderboardRow({
    required int rank,
    required int id,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
    @Default(0) int points,
    UserStatus? status,
  }) = _LeaderboardRow;

  factory LeaderboardRow.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardRowFromJson(json);

  /// Нормализация бэка перед парсингом (≈ .transform в schemas.ts):
  /// public_name → display_name fallback; null avatar_url → ''.
  factory LeaderboardRow.fromApi(Map<String, dynamic> json) {
    return LeaderboardRow.fromJson(<String, dynamic>{
      ...json,
      'display_name': json['display_name'] ?? json['public_name'] ?? '',
      'avatar_url': json['avatar_url'] ?? '',
    });
  }
}

/// Страница рейтинга (LimitOffsetPagination DRF).
/// `next` — полный URL с query-параметром `offset` (НЕ cursor!).
@freezed
class LeaderboardPage with _$LeaderboardPage {
  const factory LeaderboardPage({
    int? count,
    String? next,
    String? previous,
    @Default(<LeaderboardRow>[]) List<LeaderboardRow> results,
  }) = _LeaderboardPage;

  factory LeaderboardPage.fromJson(Map<String, dynamic> json) {
    final raw = (json['results'] as List<dynamic>? ?? <dynamic>[]);
    final rows = raw
        .map((e) => LeaderboardRow.fromApi(e as Map<String, dynamic>))
        .toList();
    return LeaderboardPage(
      count: json['count'] as int?,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: rows,
    );
  }
}
