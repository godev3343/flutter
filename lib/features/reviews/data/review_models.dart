// lib/features/reviews/data/review_models.dart
//
// Модели фичи «Отзывы места». Порт ../frontend/src/features/reviews/schemas.ts.
// Нормализация на границе (как в вебе через zod transform):
//   id (бэк int) → String; photo_url "" → null; is_liked null → false;
//   avatar_url null/undefined → "".
// DRF LimitOffsetPagination: {count, next, previous, results}.
//
// CreateReviewInput / UpdateReviewInput — простые классы с toJson().
// Update частичный: для photo_key различаем «не передан» vs «передан null»
// через sentinel (см. UpdateReviewInput.photoKey).
import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_models.freezed.dart';

/// Мини-профиль автора отзыва.
/// apps/reviews/serializers/output.py::_ReviewUserMiniSerializer.
@freezed
class ReviewUser with _$ReviewUser {
  const factory ReviewUser({
    required String id,
    @JsonKey(name: 'public_name') @Default('') String publicName,
    // Бэк отдаёт "" для юзеров без аватара; null/undefined → "" (как в вебе).
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
  }) = _ReviewUser;

  factory ReviewUser.fromJson(Map<String, dynamic> json) {
    return ReviewUser(
      id: json['id']?.toString() ?? '',
      publicName: (json['public_name'] ?? '') as String,
      avatarUrl: (json['avatar_url'] ?? '') as String,
    );
  }
}

/// Сам отзыв. apps/reviews/serializers/output.py::ReviewSerializer.
///
/// is_liked: bool|null — null когда юзер не залогинен; нормализуем в false.
/// photo_url: пустую строку нормализуем в null.
@freezed
class Review with _$Review {
  const factory Review({
    required String id,
    required int rating,
    @Default('') String text,
    required ReviewUser user,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'likes_count') @Default(0) int likesCount,
    @JsonKey(name: 'is_liked') @Default(false) bool isLiked,
    @JsonKey(name: 'is_mine') @Default(false) bool isMine,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
    @JsonKey(name: 'updated_at') @Default('') String updatedAt,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) {
    final rawPhoto = json['photo_url'] as String?;
    return Review(
      id: json['id']?.toString() ?? '',
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      text: (json['text'] ?? '') as String,
      user: ReviewUser.fromJson(
        (json['user'] as Map<String, dynamic>?) ?? const {},
      ),
      photoUrl: (rawPhoto != null && rawPhoto.isNotEmpty) ? rawPhoto : null,
      likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      isMine: json['is_mine'] as bool? ?? false,
      createdAt: (json['created_at'] ?? '') as String,
      updatedAt: (json['updated_at'] ?? '') as String,
    );
  }
}

/// GET /api/places/{id}/reviews — DRF LimitOffsetPagination.
/// Формат: {count, next, previous, results} (НЕ cursor как в checkins/feed).
@freezed
class ReviewsPage with _$ReviewsPage {
  const factory ReviewsPage({
    @Default(0) int count,
    String? next,
    String? previous,
    @Default(<Review>[]) List<Review> results,
  }) = _ReviewsPage;

  factory ReviewsPage.fromJson(Map<String, dynamic> json) {
    return ReviewsPage(
      count: (json['count'] as num?)?.toInt() ?? 0,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>? ?? const [])
          .cast<Map<String, dynamic>>()
          .map(Review.fromJson)
          .toList(),
    );
  }
}

/// POST/DELETE /api/reviews/{id}/like ответ.
/// result присутствует только в POST ("created"|"exists"), в DELETE его нет.
@freezed
class LikeResponse with _$LikeResponse {
  const factory LikeResponse({
    @JsonKey(name: 'likes_count') @Default(0) int likesCount,
    @JsonKey(name: 'is_liked') @Default(false) bool isLiked,
    String? result,
  }) = _LikeResponse;

  factory LikeResponse.fromJson(Map<String, dynamic> json) {
    return LikeResponse(
      likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
      isLiked: json['is_liked'] as bool? ?? false,
      result: json['result'] as String?,
    );
  }
}

/// POST body. text допускает blank (default ""), photo_key опциональный.
class CreateReviewInput {
  const CreateReviewInput({
    required this.rating,
    this.text = '',
    this.photoKey,
  });

  final int rating;
  final String text;
  final String? photoKey;

  Map<String, dynamic> toJson() {
    final body = <String, dynamic>{'rating': rating, 'text': text};
    if (photoKey != null) body['photo_key'] = photoKey;
    return body;
  }
}

/// Sentinel: «photo_key не передан». Отличается от явного null (= удалить фото).
const Object _photoKeyUnset = Object();

/// PATCH body. Все поля optional, но at-least-one required (бэк отобьёт 400).
///
/// photo_key различает три состояния:
///   - не передан (по умолчанию)        → ключ не кладём в body;
///   - явный null (`photoKey: null`)    → body['photo_key'] = null (удалить фото);
///   - строка `key`                     → body['photo_key'] = key.
/// Используй фабрику [UpdateReviewInput.clearPhoto] для удаления фото.
class UpdateReviewInput {
  const UpdateReviewInput({
    this.rating,
    this.text,
    Object? photoKey = _photoKeyUnset,
  }) :
        // ignore: prefer_initializing_formals — публичный photoKey != приватного поля
        _photoKey = photoKey;

  /// Удобный конструктор для удаления фото (photo_key = null).
  const UpdateReviewInput.clearPhoto({this.rating, this.text})
      : _photoKey = null;

  final int? rating;
  final String? text;
  final Object? _photoKey;

  bool get _photoKeyProvided => !identical(_photoKey, _photoKeyUnset);

  /// Значение photo_key (null = удалить), валидно только при [_photoKeyProvided].
  String? get photoKey => _photoKey as String?;

  Map<String, dynamic> toJson() {
    final body = <String, dynamic>{};
    if (rating != null) body['rating'] = rating;
    if (text != null) body['text'] = text;
    if (_photoKeyProvided) body['photo_key'] = _photoKey;
    return body;
  }

  bool get isEmpty => toJson().isEmpty;
}
