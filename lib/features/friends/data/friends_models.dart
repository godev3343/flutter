// lib/features/friends/data/friends_models.dart
//
// Модели фичи «Друзья». Порт ../frontend/src/features/friends/schemas.ts.
//
// Бэк (apps/social) отдаёт юзеров через `public_name` (computed) — фронт-UI
// использует `display_name`. Маппим в fromJson. Friendship на бэке имеет три
// разных shape (incoming/outgoing/friends-flat) — нормализуем в единый
// Friendship {id, user, status, createdAt} через factory-конструкторы.
//
// snake_case полей бэка маппим через JsonKey. Строки → @Default('') (бэк шлёт
// null для пустых). preferred_vibes/status переиспользуем из auth_models.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/theme/app_colors.dart';
import '../../auth/data/auth_models.dart';

part 'friends_models.freezed.dart';
part 'friends_models.g.dart';

/// Friendship-статус юзера относительно текущего (apps/social annotate-логика):
///   none — никаких отношений;
///   pendingIncoming — мне отправили, надо принять/отклонить;
///   pendingOutgoing — я отправил заявку, жду ответа;
///   friends — взаимная дружба;
///   self — это я сам.
/// JSON-значения — snake_case (см. friendshipStatusSchema).
enum FriendshipStatus {
  @JsonValue('none')
  none,
  @JsonValue('pending_incoming')
  pendingIncoming,
  @JsonValue('pending_outgoing')
  pendingOutgoing,
  @JsonValue('friends')
  friends,
  @JsonValue('self')
  self,
}

/// Публичный юзер из /api/users/search и /api/users/{id}.
/// Бэк отдаёт `public_name`; нормализуем в displayName в fromJson.
@freezed
class PublicUser with _$PublicUser {
  const factory PublicUser({
    required int id,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
    @Default('') String bio,
    @Default(0) int points,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    @Default(<Vibe>[])
    List<Vibe> preferredVibes,
    // friendship_status в /api/users/* приходит как CharField без enum-чека;
    // unknownEnumValue → none, чтобы не падать на новых статусах с бэка.
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    @Default(FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    // friendship_id поиск пока не отдаёт (бэк-долг #5) → null.
    @JsonKey(name: 'friendship_id') int? friendshipId,
  }) = _PublicUser;

  factory PublicUser.fromJson(Map<String, dynamic> json) =>
      _$PublicUserFromJson(json);

  /// public_name → display_name fallback (как transform в schemas.ts).
  /// Бэк отдаёт юзеров через computed `public_name`; нормализуем перед парсингом.
  factory PublicUser.fromApi(Map<String, dynamic> json) {
    return PublicUser.fromJson(<String, dynamic>{
      ...json,
      'display_name': json['display_name'] ?? json['public_name'] ?? '',
      'avatar_url': json['avatar_url'] ?? '',
    });
  }
}

/// Профиль чужого юзера из GET /api/users/{id} (UserPublicSerializer).
/// Порт userProfileSchema из schemas.ts. Отличие от PublicUser — добавлены
/// friends_count / checkins_count (в выдаче поиска их нет).
/// Бэк отдаёт displayName через computed `public_name`; нормализуем в fromApi.
@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required int id,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
    @Default('') String bio,
    @Default(0) int points,
    @JsonKey(name: 'friends_count') @Default(0) int friendsCount,
    @JsonKey(name: 'checkins_count') @Default(0) int checkinsCount,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    @Default(<Vibe>[])
    List<Vibe> preferredVibes,
    // friendship_status — CharField без enum-чека; unknownEnumValue → none.
    // 'self' означает «это я сам» → UI редиректит на /profile.
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    @Default(FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') int? friendshipId,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  /// public_name → display_name fallback (как transform в schemas.ts).
  factory UserProfile.fromApi(Map<String, dynamic> json) {
    return UserProfile.fromJson(<String, dynamic>{
      ...json,
      'display_name': json['display_name'] ?? json['public_name'] ?? '',
      'avatar_url': json['avatar_url'] ?? '',
    });
  }
}

/// Единый Friendship для UI (списки друзей/заявок).
/// status: 'pending' | 'accepted'; createdAt пустой для плоских друзей.
@freezed
class Friendship with _$Friendship {
  const factory Friendship({
    required int id,
    required PublicUser user,
    @Default('accepted') String status,
    @Default('') String createdAt,
  }) = _Friendship;

  /// Incoming заявка: бэк → {id, from_user, created_at}.
  factory Friendship.fromIncoming(Map<String, dynamic> json) => Friendship(
        id: (json['id'] as num).toInt(),
        user: PublicUser.fromApi(json['from_user'] as Map<String, dynamic>),
        status: 'pending',
        createdAt: json['created_at'] as String? ?? '',
      );

  /// Outgoing заявка: бэк → {id, to_user, created_at}.
  factory Friendship.fromOutgoing(Map<String, dynamic> json) => Friendship(
        id: (json['id'] as num).toInt(),
        user: PublicUser.fromApi(json['to_user'] as Map<String, dynamic>),
        status: 'pending',
        createdAt: json['created_at'] as String? ?? '',
      );

  /// FriendListItem: бэк отдаёт ПЛОСКО юзера, без Friendship.id/created_at.
  /// Кладём user.id как Friendship.id (synthetic — только для key/удаления
  /// идёт по user_id через DELETE /api/friends/{user_id}).
  factory Friendship.fromFriendItem(Map<String, dynamic> json) {
    final user = PublicUser.fromApi(json);
    return Friendship(id: user.id, user: user, status: 'accepted');
  }
}

/// DRF paginated shape (LimitOffsetPagination): {count, next, previous, results}.
class Paginated<T> {
  const Paginated({required this.results, this.next, this.previous, this.count});

  final List<T> results;
  final String? next;
  final String? previous;
  final int? count;

  factory Paginated.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) itemFromJson,
  ) {
    return Paginated(
      results: (json['results'] as List<dynamic>? ?? [])
          .map((e) => itemFromJson(e as Map<String, dynamic>))
          .toList(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      count: (json['count'] as num?)?.toInt(),
    );
  }
}
