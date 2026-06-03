// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AchievementImpl _$$AchievementImplFromJson(Map<String, dynamic> json) =>
    _$AchievementImpl(
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      iconUrl: json['icon_url'] as String?,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$AchievementImplToJson(_$AchievementImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'description': instance.description,
      'icon_url': instance.iconUrl,
      'order': instance.order,
    };

_$UserAchievementImpl _$$UserAchievementImplFromJson(
  Map<String, dynamic> json,
) => _$UserAchievementImpl(
  achievement: Achievement.fromJson(
    json['achievement'] as Map<String, dynamic>,
  ),
  unlockedAt: json['unlocked_at'] as String,
);

Map<String, dynamic> _$$UserAchievementImplToJson(
  _$UserAchievementImpl instance,
) => <String, dynamic>{
  'achievement': instance.achievement,
  'unlocked_at': instance.unlockedAt,
};

_$AchievementWithStatusImpl _$$AchievementWithStatusImplFromJson(
  Map<String, dynamic> json,
) => _$AchievementWithStatusImpl(
  achievement: Achievement.fromJson(
    json['achievement'] as Map<String, dynamic>,
  ),
  unlockedAt: json['unlocked_at'] as String?,
);

Map<String, dynamic> _$$AchievementWithStatusImplToJson(
  _$AchievementWithStatusImpl instance,
) => <String, dynamic>{
  'achievement': instance.achievement,
  'unlocked_at': instance.unlockedAt,
};
