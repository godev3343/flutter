// lib/features/achievements/data/achievement_models.dart
//
// Модели достижений. Порт ../frontend/src/features/achievements/schemas.ts.
//
// Achievement — каталог (AchievementSerializer). name/description уже
// локализованы на бэке (source=name_ru) — на фронте никаких трансформаций.
// icon_url nullable (бэк мог не загрузить иконку → UI рисует fallback Trophy).
// UserAchievement — разблокированная ачивка юзера (achievement вложен,
// unlocked_at = created_at алиас). AchievementWithStatus — UI-merge каталога с
// флагом unlocked (unlocked_at string|null).
import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement_models.freezed.dart';
part 'achievement_models.g.dart';

@freezed
class Achievement with _$Achievement {
  const factory Achievement({
    required String code,
    required String name,
    required String description,
    @JsonKey(name: 'icon_url') String? iconUrl,
    @Default(0) int order,
  }) = _Achievement;

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);
}

@freezed
class UserAchievement with _$UserAchievement {
  const factory UserAchievement({
    required Achievement achievement,
    @JsonKey(name: 'unlocked_at') required String unlockedAt,
  }) = _UserAchievement;

  factory UserAchievement.fromJson(Map<String, dynamic> json) =>
      _$UserAchievementFromJson(json);
}

/// Объединённый формат для UI: каталог + дата получения (null если не получено).
@freezed
class AchievementWithStatus with _$AchievementWithStatus {
  const factory AchievementWithStatus({
    required Achievement achievement,
    @JsonKey(name: 'unlocked_at') String? unlockedAt,
  }) = _AchievementWithStatus;

  factory AchievementWithStatus.fromJson(Map<String, dynamic> json) =>
      _$AchievementWithStatusFromJson(json);
}
