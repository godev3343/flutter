// lib/features/auth/data/auth_models.dart
//
// Модели auth. Порт ../frontend/src/features/auth/schemas.ts.
// snake_case полей бэка маппим через JsonKey. Строки делаем @Default(''),
// т.к. бэк присылает null для пустых (avatar_url, last_name и т.п.) —
// json_serializable трактует null как «нет значения» и подставляет дефолт.
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/theme/app_colors.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

/// Геймификационный статус юзера (apps/gamification UserStatusSerializer).
/// Бэк отдаёт встроенным полем `status` в /api/users/me. `name` уже
/// локализован (name_ru) — не переводим. Порт points/status-schema.ts.
enum StatusCode { guest, explorer, navigator, insider, legend }

@freezed
class UserStatus with _$UserStatus {
  const factory UserStatus({
    @Default(StatusCode.guest)
    @JsonKey(unknownEnumValue: StatusCode.guest)
    StatusCode code,
    @Default('') String name,
    @Default(0) int threshold,
  }) = _UserStatus;

  factory UserStatus.fromJson(Map<String, dynamic> json) =>
      _$UserStatusFromJson(json);
}

/// Пользователь из GET /api/users/me и ответа онбординга.
@freezed
class User with _$User {
  const factory User({
    required int id,
    required String email,
    @JsonKey(name: 'first_name') @Default('') String firstName,
    @JsonKey(name: 'last_name') @Default('') String lastName,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
    @Default('') String bio,
    @Default(0) int points,
    @JsonKey(name: 'is_email_verified') @Default(false) bool isEmailVerified,
    @JsonKey(name: 'is_onboarded') @Default(false) bool isOnboarded,
    @JsonKey(name: 'friends_count') @Default(0) int friendsCount,
    @JsonKey(name: 'checkins_count') @Default(0) int checkinsCount,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    @Default(<Vibe>[])
    List<Vibe> preferredVibes,
    @JsonKey(name: 'ai_context') @Default('') String aiContext,
    // status может прийти null (старый бэк/кеш) — UI деградирует через
    // deriveStatusFromPoints (см. status_helpers.dart).
    UserStatus? status,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

/// Пара токенов — ответ login / google / refresh.
@freezed
class TokenPair with _$TokenPair {
  const factory TokenPair({
    required String access,
    required String refresh,
  }) = _TokenPair;

  factory TokenPair.fromJson(Map<String, dynamic> json) =>
      _$TokenPairFromJson(json);
}

/// Ответ Google OAuth — токены + флаг новизны юзера.
@freezed
class GoogleAuthResponse with _$GoogleAuthResponse {
  const factory GoogleAuthResponse({
    required String access,
    required String refresh,
    @Default(false) bool created,
  }) = _GoogleAuthResponse;

  factory GoogleAuthResponse.fromJson(Map<String, dynamic> json) =>
      _$GoogleAuthResponseFromJson(json);
}
