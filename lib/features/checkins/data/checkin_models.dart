// lib/features/checkins/data/checkin_models.dart
//
// Модели чек-инов. Порт ../frontend/src/features/checkins/schemas.ts.
// Нормализация на границе (как в вебе через zod transform):
//   user → author, public_name → display_name, id(number) → String,
//   place{lat,lng} → place{id,name}, photo_feed_url → fallback photo_url.
// DRF CursorPagination: {next, previous, results}.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'checkin_models.freezed.dart';

/// Урезанный профиль автора чек-ина. Бэк отдаёт `user{public_name}`,
/// фронт ждёт `author{display_name}` — выравниваем в fromJson.
@freezed
class CheckinAuthor with _$CheckinAuthor {
  const factory CheckinAuthor({
    required String id,
    @Default('') String displayName,
    String? avatarUrl,
  }) = _CheckinAuthor;

  factory CheckinAuthor.fromJson(Map<String, dynamic> json) {
    return CheckinAuthor(
      id: json['id']?.toString() ?? '',
      displayName:
          (json['display_name'] ?? json['public_name'] ?? '') as String,
      avatarUrl: json['avatar_url'] as String?,
    );
  }
}

/// Мини-профиль места внутри чек-ина — бэк отдаёт только id, name, lat, lng.
@freezed
class CheckinPlace with _$CheckinPlace {
  const factory CheckinPlace({
    required String id,
    @Default('') String name,
  }) = _CheckinPlace;

  factory CheckinPlace.fromJson(Map<String, dynamic> json) {
    return CheckinPlace(
      id: json['id']?.toString() ?? '',
      name: (json['name'] ?? '') as String,
    );
  }
}

/// Сам чек-ин. Верхний уровень: user → author.
@freezed
class CheckIn with _$CheckIn {
  const factory CheckIn({
    required String id,
    required CheckinPlace place,
    required CheckinAuthor author,
    String? comment,
    String? photoUrl,
    required String createdAt,
    @Default(0) int likesCount,
    @Default(false) bool isLiked,
  }) = _CheckIn;

  factory CheckIn.fromJson(Map<String, dynamic> json) {
    final authorRaw = (json['author'] ?? json['user']) as Map<String, dynamic>?;
    return CheckIn(
      id: json['id']?.toString() ?? '',
      place: CheckinPlace.fromJson(
        (json['place'] as Map<String, dynamic>?) ?? const {},
      ),
      author: CheckinAuthor.fromJson(authorRaw ?? const {}),
      comment: json['comment'] as String?,
      // photo_feed_url бэк не отдаёт — fallback на photo_url.
      photoUrl: (json['photo_feed_url'] ?? json['photo_url']) as String?,
      createdAt: (json['created_at'] ?? '') as String,
      likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
    );
  }
}

/// Страница курсорной пагинации (DRF CheckInCursorPagination).
@freezed
class CheckinsPage with _$CheckinsPage {
  const factory CheckinsPage({
    String? next,
    String? previous,
    @Default(<CheckIn>[]) List<CheckIn> results,
  }) = _CheckinsPage;

  factory CheckinsPage.fromJson(Map<String, dynamic> json) {
    final rawResults = (json['results'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(CheckIn.fromJson)
        .toList();
    return CheckinsPage(
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: rawResults,
    );
  }
}
