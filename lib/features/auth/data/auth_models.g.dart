// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserStatusImpl _$$UserStatusImplFromJson(Map<String, dynamic> json) =>
    _$UserStatusImpl(
      code:
          $enumDecodeNullable(
            _$StatusCodeEnumMap,
            json['code'],
            unknownValue: StatusCode.guest,
          ) ??
          StatusCode.guest,
      name: json['name'] as String? ?? '',
      threshold: (json['threshold'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$UserStatusImplToJson(_$UserStatusImpl instance) =>
    <String, dynamic>{
      'code': _$StatusCodeEnumMap[instance.code]!,
      'name': instance.name,
      'threshold': instance.threshold,
    };

const _$StatusCodeEnumMap = {
  StatusCode.guest: 'guest',
  StatusCode.explorer: 'explorer',
  StatusCode.navigator: 'navigator',
  StatusCode.insider: 'insider',
  StatusCode.legend: 'legend',
};

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  firstName: json['first_name'] as String? ?? '',
  lastName: json['last_name'] as String? ?? '',
  displayName: json['display_name'] as String? ?? '',
  avatarUrl: json['avatar_url'] as String? ?? '',
  bio: json['bio'] as String? ?? '',
  points: (json['points'] as num?)?.toInt() ?? 0,
  isEmailVerified: json['is_email_verified'] as bool? ?? false,
  isOnboarded: json['is_onboarded'] as bool? ?? false,
  friendsCount: (json['friends_count'] as num?)?.toInt() ?? 0,
  checkinsCount: (json['checkins_count'] as num?)?.toInt() ?? 0,
  preferredVibes:
      (json['preferred_vibes'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$VibeEnumMap, e, unknownValue: Vibe.calm))
          .toList() ??
      const <Vibe>[],
  aiContext: json['ai_context'] as String? ?? '',
  status: json['status'] == null
      ? null
      : UserStatus.fromJson(json['status'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'bio': instance.bio,
      'points': instance.points,
      'is_email_verified': instance.isEmailVerified,
      'is_onboarded': instance.isOnboarded,
      'friends_count': instance.friendsCount,
      'checkins_count': instance.checkinsCount,
      'preferred_vibes': instance.preferredVibes
          .map((e) => _$VibeEnumMap[e]!)
          .toList(),
      'ai_context': instance.aiContext,
      'status': instance.status,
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

_$TokenPairImpl _$$TokenPairImplFromJson(Map<String, dynamic> json) =>
    _$TokenPairImpl(
      access: json['access'] as String,
      refresh: json['refresh'] as String,
    );

Map<String, dynamic> _$$TokenPairImplToJson(_$TokenPairImpl instance) =>
    <String, dynamic>{'access': instance.access, 'refresh': instance.refresh};

_$GoogleAuthResponseImpl _$$GoogleAuthResponseImplFromJson(
  Map<String, dynamic> json,
) => _$GoogleAuthResponseImpl(
  access: json['access'] as String,
  refresh: json['refresh'] as String,
  created: json['created'] as bool? ?? false,
);

Map<String, dynamic> _$$GoogleAuthResponseImplToJson(
  _$GoogleAuthResponseImpl instance,
) => <String, dynamic>{
  'access': instance.access,
  'refresh': instance.refresh,
  'created': instance.created,
};
