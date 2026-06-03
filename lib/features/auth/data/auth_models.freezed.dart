// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserStatus _$UserStatusFromJson(Map<String, dynamic> json) {
  return _UserStatus.fromJson(json);
}

/// @nodoc
mixin _$UserStatus {
  @JsonKey(unknownEnumValue: StatusCode.guest)
  StatusCode get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get threshold => throw _privateConstructorUsedError;

  /// Serializes this UserStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserStatusCopyWith<UserStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserStatusCopyWith<$Res> {
  factory $UserStatusCopyWith(
    UserStatus value,
    $Res Function(UserStatus) then,
  ) = _$UserStatusCopyWithImpl<$Res, UserStatus>;
  @useResult
  $Res call({
    @JsonKey(unknownEnumValue: StatusCode.guest) StatusCode code,
    String name,
    int threshold,
  });
}

/// @nodoc
class _$UserStatusCopyWithImpl<$Res, $Val extends UserStatus>
    implements $UserStatusCopyWith<$Res> {
  _$UserStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? threshold = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as StatusCode,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            threshold: null == threshold
                ? _value.threshold
                : threshold // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserStatusImplCopyWith<$Res>
    implements $UserStatusCopyWith<$Res> {
  factory _$$UserStatusImplCopyWith(
    _$UserStatusImpl value,
    $Res Function(_$UserStatusImpl) then,
  ) = __$$UserStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(unknownEnumValue: StatusCode.guest) StatusCode code,
    String name,
    int threshold,
  });
}

/// @nodoc
class __$$UserStatusImplCopyWithImpl<$Res>
    extends _$UserStatusCopyWithImpl<$Res, _$UserStatusImpl>
    implements _$$UserStatusImplCopyWith<$Res> {
  __$$UserStatusImplCopyWithImpl(
    _$UserStatusImpl _value,
    $Res Function(_$UserStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? threshold = null,
  }) {
    return _then(
      _$UserStatusImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as StatusCode,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        threshold: null == threshold
            ? _value.threshold
            : threshold // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserStatusImpl implements _UserStatus {
  const _$UserStatusImpl({
    @JsonKey(unknownEnumValue: StatusCode.guest) this.code = StatusCode.guest,
    this.name = '',
    this.threshold = 0,
  });

  factory _$UserStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserStatusImplFromJson(json);

  @override
  @JsonKey(unknownEnumValue: StatusCode.guest)
  final StatusCode code;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final int threshold;

  @override
  String toString() {
    return 'UserStatus(code: $code, name: $name, threshold: $threshold)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserStatusImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, name, threshold);

  /// Create a copy of UserStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserStatusImplCopyWith<_$UserStatusImpl> get copyWith =>
      __$$UserStatusImplCopyWithImpl<_$UserStatusImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserStatusImplToJson(this);
  }
}

abstract class _UserStatus implements UserStatus {
  const factory _UserStatus({
    @JsonKey(unknownEnumValue: StatusCode.guest) final StatusCode code,
    final String name,
    final int threshold,
  }) = _$UserStatusImpl;

  factory _UserStatus.fromJson(Map<String, dynamic> json) =
      _$UserStatusImpl.fromJson;

  @override
  @JsonKey(unknownEnumValue: StatusCode.guest)
  StatusCode get code;
  @override
  String get name;
  @override
  int get threshold;

  /// Create a copy of UserStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserStatusImplCopyWith<_$UserStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  int get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String get avatarUrl => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_email_verified')
  bool get isEmailVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_onboarded')
  bool get isOnboarded => throw _privateConstructorUsedError;
  @JsonKey(name: 'friends_count')
  int get friendsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'checkins_count')
  int get checkinsCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes => throw _privateConstructorUsedError;
  @JsonKey(name: 'ai_context')
  String get aiContext => throw _privateConstructorUsedError; // status может прийти null (старый бэк/кеш) — UI деградирует через
  // deriveStatusFromPoints (см. status_helpers.dart).
  UserStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({
    int id,
    String email,
    @JsonKey(name: 'first_name') String firstName,
    @JsonKey(name: 'last_name') String lastName,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    @JsonKey(name: 'is_email_verified') bool isEmailVerified,
    @JsonKey(name: 'is_onboarded') bool isOnboarded,
    @JsonKey(name: 'friends_count') int friendsCount,
    @JsonKey(name: 'checkins_count') int checkinsCount,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'ai_context') String aiContext,
    UserStatus? status,
  });

  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? isEmailVerified = null,
    Object? isOnboarded = null,
    Object? friendsCount = null,
    Object? checkinsCount = null,
    Object? preferredVibes = null,
    Object? aiContext = null,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            firstName: null == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String,
            lastName: null == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String,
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
            isEmailVerified: null == isEmailVerified
                ? _value.isEmailVerified
                : isEmailVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            isOnboarded: null == isOnboarded
                ? _value.isOnboarded
                : isOnboarded // ignore: cast_nullable_to_non_nullable
                      as bool,
            friendsCount: null == friendsCount
                ? _value.friendsCount
                : friendsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            checkinsCount: null == checkinsCount
                ? _value.checkinsCount
                : checkinsCount // ignore: cast_nullable_to_non_nullable
                      as int,
            preferredVibes: null == preferredVibes
                ? _value.preferredVibes
                : preferredVibes // ignore: cast_nullable_to_non_nullable
                      as List<Vibe>,
            aiContext: null == aiContext
                ? _value.aiContext
                : aiContext // ignore: cast_nullable_to_non_nullable
                      as String,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UserStatus?,
          )
          as $Val,
    );
  }

  /// Create a copy of User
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
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
    _$UserImpl value,
    $Res Function(_$UserImpl) then,
  ) = __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String email,
    @JsonKey(name: 'first_name') String firstName,
    @JsonKey(name: 'last_name') String lastName,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    String bio,
    int points,
    @JsonKey(name: 'is_email_verified') bool isEmailVerified,
    @JsonKey(name: 'is_onboarded') bool isOnboarded,
    @JsonKey(name: 'friends_count') int friendsCount,
    @JsonKey(name: 'checkins_count') int checkinsCount,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    List<Vibe> preferredVibes,
    @JsonKey(name: 'ai_context') String aiContext,
    UserStatus? status,
  });

  @override
  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
    : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? bio = null,
    Object? points = null,
    Object? isEmailVerified = null,
    Object? isOnboarded = null,
    Object? friendsCount = null,
    Object? checkinsCount = null,
    Object? preferredVibes = null,
    Object? aiContext = null,
    Object? status = freezed,
  }) {
    return _then(
      _$UserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        firstName: null == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String,
        lastName: null == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String,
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
        isEmailVerified: null == isEmailVerified
            ? _value.isEmailVerified
            : isEmailVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
        isOnboarded: null == isOnboarded
            ? _value.isOnboarded
            : isOnboarded // ignore: cast_nullable_to_non_nullable
                  as bool,
        friendsCount: null == friendsCount
            ? _value.friendsCount
            : friendsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        checkinsCount: null == checkinsCount
            ? _value.checkinsCount
            : checkinsCount // ignore: cast_nullable_to_non_nullable
                  as int,
        preferredVibes: null == preferredVibes
            ? _value._preferredVibes
            : preferredVibes // ignore: cast_nullable_to_non_nullable
                  as List<Vibe>,
        aiContext: null == aiContext
            ? _value.aiContext
            : aiContext // ignore: cast_nullable_to_non_nullable
                  as String,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as UserStatus?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl({
    required this.id,
    required this.email,
    @JsonKey(name: 'first_name') this.firstName = '',
    @JsonKey(name: 'last_name') this.lastName = '',
    @JsonKey(name: 'display_name') this.displayName = '',
    @JsonKey(name: 'avatar_url') this.avatarUrl = '',
    this.bio = '',
    this.points = 0,
    @JsonKey(name: 'is_email_verified') this.isEmailVerified = false,
    @JsonKey(name: 'is_onboarded') this.isOnboarded = false,
    @JsonKey(name: 'friends_count') this.friendsCount = 0,
    @JsonKey(name: 'checkins_count') this.checkinsCount = 0,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes = const <Vibe>[],
    @JsonKey(name: 'ai_context') this.aiContext = '',
    this.status,
  }) : _preferredVibes = preferredVibes;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final int id;
  @override
  final String email;
  @override
  @JsonKey(name: 'first_name')
  final String firstName;
  @override
  @JsonKey(name: 'last_name')
  final String lastName;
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
  @JsonKey(name: 'is_email_verified')
  final bool isEmailVerified;
  @override
  @JsonKey(name: 'is_onboarded')
  final bool isOnboarded;
  @override
  @JsonKey(name: 'friends_count')
  final int friendsCount;
  @override
  @JsonKey(name: 'checkins_count')
  final int checkinsCount;
  final List<Vibe> _preferredVibes;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes {
    if (_preferredVibes is EqualUnmodifiableListView) return _preferredVibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preferredVibes);
  }

  @override
  @JsonKey(name: 'ai_context')
  final String aiContext;
  // status может прийти null (старый бэк/кеш) — UI деградирует через
  // deriveStatusFromPoints (см. status_helpers.dart).
  @override
  final UserStatus? status;

  @override
  String toString() {
    return 'User(id: $id, email: $email, firstName: $firstName, lastName: $lastName, displayName: $displayName, avatarUrl: $avatarUrl, bio: $bio, points: $points, isEmailVerified: $isEmailVerified, isOnboarded: $isOnboarded, friendsCount: $friendsCount, checkinsCount: $checkinsCount, preferredVibes: $preferredVibes, aiContext: $aiContext, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.isEmailVerified, isEmailVerified) ||
                other.isEmailVerified == isEmailVerified) &&
            (identical(other.isOnboarded, isOnboarded) ||
                other.isOnboarded == isOnboarded) &&
            (identical(other.friendsCount, friendsCount) ||
                other.friendsCount == friendsCount) &&
            (identical(other.checkinsCount, checkinsCount) ||
                other.checkinsCount == checkinsCount) &&
            const DeepCollectionEquality().equals(
              other._preferredVibes,
              _preferredVibes,
            ) &&
            (identical(other.aiContext, aiContext) ||
                other.aiContext == aiContext) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    email,
    firstName,
    lastName,
    displayName,
    avatarUrl,
    bio,
    points,
    isEmailVerified,
    isOnboarded,
    friendsCount,
    checkinsCount,
    const DeepCollectionEquality().hash(_preferredVibes),
    aiContext,
    status,
  );

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(this);
  }
}

abstract class _User implements User {
  const factory _User({
    required final int id,
    required final String email,
    @JsonKey(name: 'first_name') final String firstName,
    @JsonKey(name: 'last_name') final String lastName,
    @JsonKey(name: 'display_name') final String displayName,
    @JsonKey(name: 'avatar_url') final String avatarUrl,
    final String bio,
    final int points,
    @JsonKey(name: 'is_email_verified') final bool isEmailVerified,
    @JsonKey(name: 'is_onboarded') final bool isOnboarded,
    @JsonKey(name: 'friends_count') final int friendsCount,
    @JsonKey(name: 'checkins_count') final int checkinsCount,
    @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
    final List<Vibe> preferredVibes,
    @JsonKey(name: 'ai_context') final String aiContext,
    final UserStatus? status,
  }) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  int get id;
  @override
  String get email;
  @override
  @JsonKey(name: 'first_name')
  String get firstName;
  @override
  @JsonKey(name: 'last_name')
  String get lastName;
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
  @JsonKey(name: 'is_email_verified')
  bool get isEmailVerified;
  @override
  @JsonKey(name: 'is_onboarded')
  bool get isOnboarded;
  @override
  @JsonKey(name: 'friends_count')
  int get friendsCount;
  @override
  @JsonKey(name: 'checkins_count')
  int get checkinsCount;
  @override
  @JsonKey(name: 'preferred_vibes', unknownEnumValue: Vibe.calm)
  List<Vibe> get preferredVibes;
  @override
  @JsonKey(name: 'ai_context')
  String get aiContext; // status может прийти null (старый бэк/кеш) — UI деградирует через
  // deriveStatusFromPoints (см. status_helpers.dart).
  @override
  UserStatus? get status;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenPair _$TokenPairFromJson(Map<String, dynamic> json) {
  return _TokenPair.fromJson(json);
}

/// @nodoc
mixin _$TokenPair {
  String get access => throw _privateConstructorUsedError;
  String get refresh => throw _privateConstructorUsedError;

  /// Serializes this TokenPair to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenPairCopyWith<TokenPair> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenPairCopyWith<$Res> {
  factory $TokenPairCopyWith(TokenPair value, $Res Function(TokenPair) then) =
      _$TokenPairCopyWithImpl<$Res, TokenPair>;
  @useResult
  $Res call({String access, String refresh});
}

/// @nodoc
class _$TokenPairCopyWithImpl<$Res, $Val extends TokenPair>
    implements $TokenPairCopyWith<$Res> {
  _$TokenPairCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? access = null, Object? refresh = null}) {
    return _then(
      _value.copyWith(
            access: null == access
                ? _value.access
                : access // ignore: cast_nullable_to_non_nullable
                      as String,
            refresh: null == refresh
                ? _value.refresh
                : refresh // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TokenPairImplCopyWith<$Res>
    implements $TokenPairCopyWith<$Res> {
  factory _$$TokenPairImplCopyWith(
    _$TokenPairImpl value,
    $Res Function(_$TokenPairImpl) then,
  ) = __$$TokenPairImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String access, String refresh});
}

/// @nodoc
class __$$TokenPairImplCopyWithImpl<$Res>
    extends _$TokenPairCopyWithImpl<$Res, _$TokenPairImpl>
    implements _$$TokenPairImplCopyWith<$Res> {
  __$$TokenPairImplCopyWithImpl(
    _$TokenPairImpl _value,
    $Res Function(_$TokenPairImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TokenPair
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? access = null, Object? refresh = null}) {
    return _then(
      _$TokenPairImpl(
        access: null == access
            ? _value.access
            : access // ignore: cast_nullable_to_non_nullable
                  as String,
        refresh: null == refresh
            ? _value.refresh
            : refresh // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenPairImpl implements _TokenPair {
  const _$TokenPairImpl({required this.access, required this.refresh});

  factory _$TokenPairImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenPairImplFromJson(json);

  @override
  final String access;
  @override
  final String refresh;

  @override
  String toString() {
    return 'TokenPair(access: $access, refresh: $refresh)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenPairImpl &&
            (identical(other.access, access) || other.access == access) &&
            (identical(other.refresh, refresh) || other.refresh == refresh));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, access, refresh);

  /// Create a copy of TokenPair
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenPairImplCopyWith<_$TokenPairImpl> get copyWith =>
      __$$TokenPairImplCopyWithImpl<_$TokenPairImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenPairImplToJson(this);
  }
}

abstract class _TokenPair implements TokenPair {
  const factory _TokenPair({
    required final String access,
    required final String refresh,
  }) = _$TokenPairImpl;

  factory _TokenPair.fromJson(Map<String, dynamic> json) =
      _$TokenPairImpl.fromJson;

  @override
  String get access;
  @override
  String get refresh;

  /// Create a copy of TokenPair
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenPairImplCopyWith<_$TokenPairImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GoogleAuthResponse _$GoogleAuthResponseFromJson(Map<String, dynamic> json) {
  return _GoogleAuthResponse.fromJson(json);
}

/// @nodoc
mixin _$GoogleAuthResponse {
  String get access => throw _privateConstructorUsedError;
  String get refresh => throw _privateConstructorUsedError;
  bool get created => throw _privateConstructorUsedError;

  /// Serializes this GoogleAuthResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GoogleAuthResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GoogleAuthResponseCopyWith<GoogleAuthResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GoogleAuthResponseCopyWith<$Res> {
  factory $GoogleAuthResponseCopyWith(
    GoogleAuthResponse value,
    $Res Function(GoogleAuthResponse) then,
  ) = _$GoogleAuthResponseCopyWithImpl<$Res, GoogleAuthResponse>;
  @useResult
  $Res call({String access, String refresh, bool created});
}

/// @nodoc
class _$GoogleAuthResponseCopyWithImpl<$Res, $Val extends GoogleAuthResponse>
    implements $GoogleAuthResponseCopyWith<$Res> {
  _$GoogleAuthResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GoogleAuthResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? access = null,
    Object? refresh = null,
    Object? created = null,
  }) {
    return _then(
      _value.copyWith(
            access: null == access
                ? _value.access
                : access // ignore: cast_nullable_to_non_nullable
                      as String,
            refresh: null == refresh
                ? _value.refresh
                : refresh // ignore: cast_nullable_to_non_nullable
                      as String,
            created: null == created
                ? _value.created
                : created // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GoogleAuthResponseImplCopyWith<$Res>
    implements $GoogleAuthResponseCopyWith<$Res> {
  factory _$$GoogleAuthResponseImplCopyWith(
    _$GoogleAuthResponseImpl value,
    $Res Function(_$GoogleAuthResponseImpl) then,
  ) = __$$GoogleAuthResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String access, String refresh, bool created});
}

/// @nodoc
class __$$GoogleAuthResponseImplCopyWithImpl<$Res>
    extends _$GoogleAuthResponseCopyWithImpl<$Res, _$GoogleAuthResponseImpl>
    implements _$$GoogleAuthResponseImplCopyWith<$Res> {
  __$$GoogleAuthResponseImplCopyWithImpl(
    _$GoogleAuthResponseImpl _value,
    $Res Function(_$GoogleAuthResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GoogleAuthResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? access = null,
    Object? refresh = null,
    Object? created = null,
  }) {
    return _then(
      _$GoogleAuthResponseImpl(
        access: null == access
            ? _value.access
            : access // ignore: cast_nullable_to_non_nullable
                  as String,
        refresh: null == refresh
            ? _value.refresh
            : refresh // ignore: cast_nullable_to_non_nullable
                  as String,
        created: null == created
            ? _value.created
            : created // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GoogleAuthResponseImpl implements _GoogleAuthResponse {
  const _$GoogleAuthResponseImpl({
    required this.access,
    required this.refresh,
    this.created = false,
  });

  factory _$GoogleAuthResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GoogleAuthResponseImplFromJson(json);

  @override
  final String access;
  @override
  final String refresh;
  @override
  @JsonKey()
  final bool created;

  @override
  String toString() {
    return 'GoogleAuthResponse(access: $access, refresh: $refresh, created: $created)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GoogleAuthResponseImpl &&
            (identical(other.access, access) || other.access == access) &&
            (identical(other.refresh, refresh) || other.refresh == refresh) &&
            (identical(other.created, created) || other.created == created));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, access, refresh, created);

  /// Create a copy of GoogleAuthResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GoogleAuthResponseImplCopyWith<_$GoogleAuthResponseImpl> get copyWith =>
      __$$GoogleAuthResponseImplCopyWithImpl<_$GoogleAuthResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GoogleAuthResponseImplToJson(this);
  }
}

abstract class _GoogleAuthResponse implements GoogleAuthResponse {
  const factory _GoogleAuthResponse({
    required final String access,
    required final String refresh,
    final bool created,
  }) = _$GoogleAuthResponseImpl;

  factory _GoogleAuthResponse.fromJson(Map<String, dynamic> json) =
      _$GoogleAuthResponseImpl.fromJson;

  @override
  String get access;
  @override
  String get refresh;
  @override
  bool get created;

  /// Create a copy of GoogleAuthResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GoogleAuthResponseImplCopyWith<_$GoogleAuthResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
