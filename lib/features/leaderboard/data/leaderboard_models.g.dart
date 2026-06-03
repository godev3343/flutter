// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaderboardRowImpl _$$LeaderboardRowImplFromJson(Map<String, dynamic> json) =>
    _$LeaderboardRowImpl(
      rank: (json['rank'] as num).toInt(),
      id: (json['id'] as num).toInt(),
      displayName: json['display_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      points: (json['points'] as num?)?.toInt() ?? 0,
      status: json['status'] == null
          ? null
          : UserStatus.fromJson(json['status'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LeaderboardRowImplToJson(
  _$LeaderboardRowImpl instance,
) => <String, dynamic>{
  'rank': instance.rank,
  'id': instance.id,
  'display_name': instance.displayName,
  'avatar_url': instance.avatarUrl,
  'points': instance.points,
  'status': instance.status,
};
