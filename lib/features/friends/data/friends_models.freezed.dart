// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friends_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PublicUser _$PublicUserFromJson(Map<String, dynamic> json) {
  return _PublicUser.fromJson(json);
}

/// @nodoc
mixin _$PublicUser {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String get avatarUrl => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  UserStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes => throw _privateConstructorUsedError; // friendship_status в /api/users/* приходит как CharField без enum-чека;
  // unknownEnumValue → none, чтобы не падать на новых статусах с бэка.
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  FriendshipStatus get friendshipStatus => throw _privateConstructorUsedError; // friendship_id поиск пока не отдаёт (бэк-долг #5) → null.
  @JsonKey(name: 'friendship_id')
  int? get friendshipId => throw _privateConstructorUsedError;

  /// Serializes this PublicUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PublicUserCopyWith<PublicUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PublicUserCopyWith<$Res> {
  factory $PublicUserCopyWith(
    PublicUser value,
    $Res Function(PublicUser) then,
  ) = _$PublicUserCopyWithImpl<$Res, PublicUser>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') int? friendshipId,
  });

  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$PublicUserCopyWithImpl<$Res, $Val extends PublicUser>
    implements $PublicUserCopyWith<$Res> {
  _$PublicUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? status = freezed,
    Object? preferredVibes = null,
    Object? friendshipStatus = null,
    Object? friendshipId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            avatarUrl: null == avatarUrl
                ? _value.avatarUrl
                : avatarUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            bio: null == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String,
            points: null == points
                ? _value.points
                : points // ignore: cast_nullable_to_non_nullable
                      as int,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UserStatus?,
            preferredVibes: null == preferredVibes
                ? _value.preferredVibes
                : preferredVibes // ignore: cast_nullable_to_non_nullable
                      as List<Vibe>,
            friendshipStatus: null == friendshipStatus
                ? _value.friendshipStatus
                : friendshipStatus // ignore: cast_nullable_to_non_nullable
                      as FriendshipStatus,
            friendshipId: freezed == friendshipId
                ? _value.friendshipId
                : friendshipId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatusCopyWith<$Res>? get status {
    if (_value.status == null) {
      return null;
    }

    return $UserStatusCopyWith<$Res>(_value.status!, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PublicUserImplCopyWith<$Res>
    implements $PublicUserCopyWith<$Res> {
  factory _$$PublicUserImplCopyWith(
    _$PublicUserImpl value,
    $Res Function(_$PublicUserImpl) then,
  ) = __$$PublicUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') int? friendshipId,
  });

  @override
  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$PublicUserImplCopyWithImpl<$Res>
    extends _$PublicUserCopyWithImpl<$Res, _$PublicUserImpl>
    implements _$$PublicUserImplCopyWith<$Res> {
  __$$PublicUserImplCopyWithImpl(
    _$PublicUserImpl _value,
    $Res Function(_$PublicUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? status = freezed,
    Object? preferredVibes = null,
    Object? friendshipStatus = null,
    Object? friendshipId = freezed,
  }) {
    return _then(
      _$PublicUserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        avatarUrl: null == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        bio: null == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String,
        points: null == points
            ? _value.points
            : points // ignore: cast_nullable_to_non_nullable
                  as int,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as UserStatus?,
        preferredVibes: null == preferredVibes
            ? _value._preferredVibes
            : preferredVibes // ignore: cast_nullable_to_non_nullable
                  as List<Vibe>,
        friendshipStatus: null == friendshipStatus
            ? _value.friendshipStatus
            : friendshipStatus // ignore: cast_nullable_to_non_nullable
                  as FriendshipStatus,
        friendshipId: freezed == friendshipId
            ? _value.friendshipId
            : friendshipId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PublicUserImpl implements _PublicUser {
  const _$PublicUserImpl({
    required this.id,
    @JsonKey(name: 'display_name') this.displayName = '',
    @JsonKey(name: 'avatar_url') this.avatarUrl = '',
    this.bio = '',
    this.points = 0,
    this.status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes = const <Vibe>[],
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    this.friendshipStatus = FriendshipStatus.none,
    @JsonKey(name: 'friendship_id') this.friendshipId,
  }) : _preferredVibes = preferredVibes;

  factory _$PublicUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$PublicUserImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'display_name')
  final String displayName;
  @override
  @JsonKey(name: 'avatar_url')
  final String avatarUrl;
  @override
  @JsonKey()
  final String bio;
  @override
  @JsonKey()
  final int points;
  @override
  final UserStatus? status;
  final List<Vibe> _preferredVibes;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes {
    if (_preferredVibes is EqualUnmodifiableListView) return _preferredVibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preferredVibes);
  }

  // friendship_status в /api/users/* приходит как CharField без enum-чека;
  // unknownEnumValue → none, чтобы не падать на новых статусах с бэка.
  @override
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  final FriendshipStatus friendshipStatus;
  // friendship_id поиск пока не отдаёт (бэк-долг #5) → null.
  @override
  @JsonKey(name: 'friendship_id')
  final int? friendshipId;

  @override
  String toString() {
    return 'PublicUser(id: $id, displayName: $displayName, avatarUrl: $avatarUrl, bio: $bio, points: $points, status: $status, preferredVibes: $preferredVibes, friendshipStatus: $friendshipStatus, friendshipId: $friendshipId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PublicUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other._preferredVibes,
              _preferredVibes,
            ) &&
            (identical(other.friendshipStatus, friendshipStatus) ||
                other.friendshipStatus == friendshipStatus) &&
            (identical(other.friendshipId, friendshipId) ||
                other.friendshipId == friendshipId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    displayName,
    avatarUrl,
    bio,
    points,
    status,
    const DeepCollectionEquality().hash(_preferredVibes),
    friendshipStatus,
    friendshipId,
  );

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PublicUserImplCopyWith<_$PublicUserImpl> get copyWith =>
      __$$PublicUserImplCopyWithImpl<_$PublicUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PublicUserImplToJson(this);
  }
}

abstract class _PublicUser implements PublicUser {
  const factory _PublicUser({
    required final int id,
    @JsonKey(name: 'display_name') final String displayName,
    @JsonKey(name: 'avatar_url') final String avatarUrl,
    final String bio,
    final int points,
    final UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    final FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') final int? friendshipId,
  }) = _$PublicUserImpl;

  factory _PublicUser.fromJson(Map<String, dynamic> json) =
      _$PublicUserImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'display_name')
  String get displayName;
  @override
  @JsonKey(name: 'avatar_url')
  String get avatarUrl;
  @override
  String get bio;
  @override
  int get points;
  @override
  UserStatus? get status;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes; // friendship_status в /api/users/* приходит как CharField без enum-чека;
  // unknownEnumValue → none, чтобы не падать на новых статусах с бэка.
  @override
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  FriendshipStatus get friendshipStatus; // friendship_id поиск пока не отдаёт (бэк-долг #5) → null.
  @override
  @JsonKey(name: 'friendship_id')
  int? get friendshipId;

  /// Create a copy of PublicUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PublicUserImplCopyWith<_$PublicUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) {
  return _UserProfile.fromJson(json);
}

/// @nodoc
mixin _$UserProfile {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String get avatarUrl => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  @JsonKey(name: 'friends_count')
  int get friendsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'checkins_count')
  int get checkinsCount => throw _privateConstructorUsedError;
  UserStatus? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes => throw _privateConstructorUsedError; // friendship_status — CharField без enum-чека; unknownEnumValue → none.
  // 'self' означает «это я сам» → UI редиректит на /profile.
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  FriendshipStatus get friendshipStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'friendship_id')
  int? get friendshipId => throw _privateConstructorUsedError;

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
    UserProfile value,
    $Res Function(UserProfile) then,
  ) = _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    @JsonKey(name: 'friends_count') int friendsCount,
    @JsonKey(name: 'checkins_count') int checkinsCount,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') int? friendshipId,
  });

  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? friendsCount = null,
    Object? checkinsCount = null,
    Object? status = freezed,
    Object? preferredVibes = null,
    Object? friendshipStatus = null,
    Object? friendshipId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            avatarUrl: null == avatarUrl
                ? _value.avatarUrl
                : avatarUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            bio: null == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String,
            points: null == points
                ? _value.points
                : points // ignore: cast_nullable_to_non_nullable
                      as int,
            friendsCount: null == friendsCount
                ? _value.friendsCount
                : friendsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            checkinsCount: null == checkinsCount
                ? _value.checkinsCount
                : checkinsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UserStatus?,
            preferredVibes: null == preferredVibes
                ? _value.preferredVibes
                : preferredVibes // ignore: cast_nullable_to_non_nullable
                      as List<Vibe>,
            friendshipStatus: null == friendshipStatus
                ? _value.friendshipStatus
                : friendshipStatus // ignore: cast_nullable_to_non_nullable
                      as FriendshipStatus,
            friendshipId: freezed == friendshipId
                ? _value.friendshipId
                : friendshipId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatusCopyWith<$Res>? get status {
    if (_value.status == null) {
      return null;
    }

    return $UserStatusCopyWith<$Res>(_value.status!, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
    _$UserProfileImpl value,
    $Res Function(_$UserProfileImpl) then,
  ) = __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    @JsonKey(name: 'friends_count') int friendsCount,
    @JsonKey(name: 'checkins_count') int checkinsCount,
    UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') int? friendshipId,
  });

  @override
  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
    _$UserProfileImpl _value,
    $Res Function(_$UserProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? friendsCount = null,
    Object? checkinsCount = null,
    Object? status = freezed,
    Object? preferredVibes = null,
    Object? friendshipStatus = null,
    Object? friendshipId = freezed,
  }) {
    return _then(
      _$UserProfileImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        avatarUrl: null == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        bio: null == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String,
        points: null == points
            ? _value.points
            : points // ignore: cast_nullable_to_non_nullable
                  as int,
        friendsCount: null == friendsCount
            ? _value.friendsCount
            : friendsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        checkinsCount: null == checkinsCount
            ? _value.checkinsCount
            : checkinsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as UserStatus?,
        preferredVibes: null == preferredVibes
            ? _value._preferredVibes
            : preferredVibes // ignore: cast_nullable_to_non_nullable
                  as List<Vibe>,
        friendshipStatus: null == friendshipStatus
            ? _value.friendshipStatus
            : friendshipStatus // ignore: cast_nullable_to_non_nullable
                  as FriendshipStatus,
        friendshipId: freezed == friendshipId
            ? _value.friendshipId
            : friendshipId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileImpl implements _UserProfile {
  const _$UserProfileImpl({
    required this.id,
    @JsonKey(name: 'display_name') this.displayName = '',
    @JsonKey(name: 'avatar_url') this.avatarUrl = '',
    this.bio = '',
    this.points = 0,
    @JsonKey(name: 'friends_count') this.friendsCount = 0,
    @JsonKey(name: 'checkins_count') this.checkinsCount = 0,
    this.status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes = const <Vibe>[],
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    this.friendshipStatus = FriendshipStatus.none,
    @JsonKey(name: 'friendship_id') this.friendshipId,
  }) : _preferredVibes = preferredVibes;

  factory _$UserProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'display_name')
  final String displayName;
  @override
  @JsonKey(name: 'avatar_url')
  final String avatarUrl;
  @override
  @JsonKey()
  final String bio;
  @override
  @JsonKey()
  final int points;
  @override
  @JsonKey(name: 'friends_count')
  final int friendsCount;
  @override
  @JsonKey(name: 'checkins_count')
  final int checkinsCount;
  @override
  final UserStatus? status;
  final List<Vibe> _preferredVibes;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes {
    if (_preferredVibes is EqualUnmodifiableListView) return _preferredVibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preferredVibes);
  }

  // friendship_status — CharField без enum-чека; unknownEnumValue → none.
  // 'self' означает «это я сам» → UI редиректит на /profile.
  @override
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  final FriendshipStatus friendshipStatus;
  @override
  @JsonKey(name: 'friendship_id')
  final int? friendshipId;

  @override
  String toString() {
    return 'UserProfile(id: $id, displayName: $displayName, avatarUrl: $avatarUrl, bio: $bio, points: $points, friendsCount: $friendsCount, checkinsCount: $checkinsCount, status: $status, preferredVibes: $preferredVibes, friendshipStatus: $friendshipStatus, friendshipId: $friendshipId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.friendsCount, friendsCount) ||
                other.friendsCount == friendsCount) &&
            (identical(other.checkinsCount, checkinsCount) ||
                other.checkinsCount == checkinsCount) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(
              other._preferredVibes,
              _preferredVibes,
            ) &&
            (identical(other.friendshipStatus, friendshipStatus) ||
                other.friendshipStatus == friendshipStatus) &&
            (identical(other.friendshipId, friendshipId) ||
                other.friendshipId == friendshipId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    displayName,
    avatarUrl,
    bio,
    points,
    friendsCount,
    checkinsCount,
    status,
    const DeepCollectionEquality().hash(_preferredVibes),
    friendshipStatus,
    friendshipId,
  );

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileImplToJson(this);
  }
}

abstract class _UserProfile implements UserProfile {
  const factory _UserProfile({
    required final int id,
    @JsonKey(name: 'display_name') final String displayName,
    @JsonKey(name: 'avatar_url') final String avatarUrl,
    final String bio,
    final int points,
    @JsonKey(name: 'friends_count') final int friendsCount,
    @JsonKey(name: 'checkins_count') final int checkinsCount,
    final UserStatus? status,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes,
    @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
    final FriendshipStatus friendshipStatus,
    @JsonKey(name: 'friendship_id') final int? friendshipId,
  }) = _$UserProfileImpl;

  factory _UserProfile.fromJson(Map<String, dynamic> json) =
      _$UserProfileImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'display_name')
  String get displayName;
  @override
  @JsonKey(name: 'avatar_url')
  String get avatarUrl;
  @override
  String get bio;
  @override
  int get points;
  @override
  @JsonKey(name: 'friends_count')
  int get friendsCount;
  @override
  @JsonKey(name: 'checkins_count')
  int get checkinsCount;
  @override
  UserStatus? get status;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes; // friendship_status — CharField без enum-чека; unknownEnumValue → none.
  // 'self' означает «это я сам» → UI редиректит на /profile.
  @override
  @JsonKey(name: 'friendship_status', unknownEnumValue: FriendshipStatus.none)
  FriendshipStatus get friendshipStatus;
  @override
  @JsonKey(name: 'friendship_id')
  int? get friendshipId;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Friendship {
  int get id => throw _privateConstructorUsedError;
  PublicUser get user => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FriendshipCopyWith<Friendship> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendshipCopyWith<$Res> {
  factory $FriendshipCopyWith(
    Friendship value,
    $Res Function(Friendship) then,
  ) = _$FriendshipCopyWithImpl<$Res, Friendship>;
  @useResult
  $Res call({int id, PublicUser user, String status, String createdAt});

  $PublicUserCopyWith<$Res> get user;
}

/// @nodoc
class _$FriendshipCopyWithImpl<$Res, $Val extends Friendship>
    implements $FriendshipCopyWith<$Res> {
  _$FriendshipCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as PublicUser,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PublicUserCopyWith<$Res> get user {
    return $PublicUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FriendshipImplCopyWith<$Res>
    implements $FriendshipCopyWith<$Res> {
  factory _$$FriendshipImplCopyWith(
    _$FriendshipImpl value,
    $Res Function(_$FriendshipImpl) then,
  ) = __$$FriendshipImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, PublicUser user, String status, String createdAt});

  @override
  $PublicUserCopyWith<$Res> get user;
}

/// @nodoc
class __$$FriendshipImplCopyWithImpl<$Res>
    extends _$FriendshipCopyWithImpl<$Res, _$FriendshipImpl>
    implements _$$FriendshipImplCopyWith<$Res> {
  __$$FriendshipImplCopyWithImpl(
    _$FriendshipImpl _value,
    $Res Function(_$FriendshipImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? status = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$FriendshipImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as PublicUser,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$FriendshipImpl implements _Friendship {
  const _$FriendshipImpl({
    required this.id,
    required this.user,
    this.status = 'accepted',
    this.createdAt = '',
  });

  @override
  final int id;
  @override
  final PublicUser user;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String createdAt;

  @override
  String toString() {
    return 'Friendship(id: $id, user: $user, status: $status, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FriendshipImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, user, status, createdAt);

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FriendshipImplCopyWith<_$FriendshipImpl> get copyWith =>
      __$$FriendshipImplCopyWithImpl<_$FriendshipImpl>(this, _$identity);
}

abstract class _Friendship implements Friendship {
  const factory _Friendship({
    required final int id,
    required final PublicUser user,
    final String status,
    final String createdAt,
  }) = _$FriendshipImpl;

  @override
  int get id;
  @override
  PublicUser get user;
  @override
  String get status;
  @override
  String get createdAt;

  /// Create a copy of Friendship
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FriendshipImplCopyWith<_$FriendshipImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
