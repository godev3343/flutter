// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PublicUserImpl _$$PublicUserImplFromJson(Map<String, dynamic> json) =>
    _$PublicUserImpl(
      id: (json['id'] as num).toInt(),
      displayName: json['display_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      points: (json['points'] as num?)?.toInt() ?? 0,
      status: json['status'] == null
          ? null
          : UserStatus.fromJson(json['status'] as Map<String, dynamic>),
      preferredVibes:
          (json['preferred_vibes'] as List<dynamic>?)
              ?.map(
                (e) => $enumDecode(_$VibeEnumMap, e, unknownValue: Vibe.calm),
              )
              .toList() ??
          const <Vibe>[],
      friendshipStatus:
          $enumDecodeNullable(
            _$FriendshipStatusEnumMap,
            json['friendship_status'],
            unknownValue: FriendshipStatus.none,
          ) ??
          FriendshipStatus.none,
      friendshipId: (json['friendship_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PublicUserImplToJson(
  _$PublicUserImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'display_name': instance.displayName,
  'avatar_url': instance.avatarUrl,
  'bio': instance.bio,
  'points': instance.points,
  'status': instance.status,
  'preferred_vibes': instance.preferredVibes
      .map((e) => _$VibeEnumMap[e]!)
      .toList(),
  'friendship_status': _$FriendshipStatusEnumMap[instance.friendshipStatus]!,
  'friendship_id': instance.friendshipId,
};

const _$VibeEnumMap = {
  Vibe.calm: 'calm',
  Vibe.active: 'active',
  Vibe.productive: 'productive',
  Vibe.romantic: 'romantic',
  Vibe.musical: 'musical',
  Vibe.gaming: 'gaming',
  Vibe.networking: 'networking',
};

const _$FriendshipStatusEnumMap = {
  FriendshipStatus.none: 'none',
  FriendshipStatus.pendingIncoming: 'pending_incoming',
  FriendshipStatus.pendingOutgoing: 'pending_outgoing',
  FriendshipStatus.friends: 'friends',
  FriendshipStatus.self: 'self',
};

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: (json['id'] as num).toInt(),
      displayName: json['display_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      points: (json['points'] as num?)?.toInt() ?? 0,
      friendsCount: (json['friends_count'] as num?)?.toInt() ?? 0,
      checkinsCount: (json['checkins_count'] as num?)?.toInt() ?? 0,
      status: json['status'] == null
          ? null
          : UserStatus.fromJson(json['status'] as Map<String, dynamic>),
      preferredVibes:
          (json['preferred_vibes'] as List<dynamic>?)
              ?.map(
                (e) => $enumDecode(_$VibeEnumMap, e, unknownValue: Vibe.calm),
              )
              .toList() ??
          const <Vibe>[],
      friendshipStatus:
          $enumDecodeNullable(
            _$FriendshipStatusEnumMap,
            json['friendship_status'],
            unknownValue: FriendshipStatus.none,
          ) ??
          FriendshipStatus.none,
      friendshipId: (json['friendship_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserProfileImplToJson(
  _$UserProfileImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'display_name': instance.displayName,
  'avatar_url': instance.avatarUrl,
  'bio': instance.bio,
  'points': instance.points,
  'friends_count': instance.friendsCount,
  'checkins_count': instance.checkinsCount,
  'status': instance.status,
  'preferred_vibes': instance.preferredVibes
      .map((e) => _$VibeEnumMap[e]!)
      .toList(),
  'friendship_status': _$FriendshipStatusEnumMap[instance.friendshipStatus]!,
  'friendship_id': instance.friendshipId,
};
