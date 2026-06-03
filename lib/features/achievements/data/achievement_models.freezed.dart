// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Achievement _$AchievementFromJson(Map<String, dynamic> json) {
  return _Achievement.fromJson(json);
}

/// @nodoc
mixin _$Achievement {
  String get code => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon_url')
  String? get iconUrl => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Serializes this Achievement to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Achievement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AchievementCopyWith<Achievement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AchievementCopyWith<$Res> {
  factory $AchievementCopyWith(
    Achievement value,
    $Res Function(Achievement) then,
  ) = _$AchievementCopyWithImpl<$Res, Achievement>;
  @useResult
  $Res call({
    String code,
    String name,
    String description,
    @JsonKey(name: 'icon_url') String? iconUrl,
    int order,
  });
}

/// @nodoc
class _$AchievementCopyWithImpl<$Res, $Val extends Achievement>
    implements $AchievementCopyWith<$Res> {
  _$AchievementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Achievement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? description = null,
    Object? iconUrl = freezed,
    Object? order = null,
  }) {
    return _then(
      _value.copyWith(
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            iconUrl: freezed == iconUrl
                ? _value.iconUrl
                : iconUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AchievementImplCopyWith<$Res>
    implements $AchievementCopyWith<$Res> {
  factory _$$AchievementImplCopyWith(
    _$AchievementImpl value,
    $Res Function(_$AchievementImpl) then,
  ) = __$$AchievementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String code,
    String name,
    String description,
    @JsonKey(name: 'icon_url') String? iconUrl,
    int order,
  });
}

/// @nodoc
class __$$AchievementImplCopyWithImpl<$Res>
    extends _$AchievementCopyWithImpl<$Res, _$AchievementImpl>
    implements _$$AchievementImplCopyWith<$Res> {
  __$$AchievementImplCopyWithImpl(
    _$AchievementImpl _value,
    $Res Function(_$AchievementImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Achievement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? name = null,
    Object? description = null,
    Object? iconUrl = freezed,
    Object? order = null,
  }) {
    return _then(
      _$AchievementImpl(
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        iconUrl: freezed == iconUrl
            ? _value.iconUrl
            : iconUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AchievementImpl implements _Achievement {
  const _$AchievementImpl({
    required this.code,
    required this.name,
    required this.description,
    @JsonKey(name: 'icon_url') this.iconUrl,
    this.order = 0,
  });

  factory _$AchievementImpl.fromJson(Map<String, dynamic> json) =>
      _$$AchievementImplFromJson(json);

  @override
  final String code;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(name: 'icon_url')
  final String? iconUrl;
  @override
  @JsonKey()
  final int order;

  @override
  String toString() {
    return 'Achievement(code: $code, name: $name, description: $description, iconUrl: $iconUrl, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AchievementImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, code, name, description, iconUrl, order);

  /// Create a copy of Achievement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AchievementImplCopyWith<_$AchievementImpl> get copyWith =>
      __$$AchievementImplCopyWithImpl<_$AchievementImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AchievementImplToJson(this);
  }
}

abstract class _Achievement implements Achievement {
  const factory _Achievement({
    required final String code,
    required final String name,
    required final String description,
    @JsonKey(name: 'icon_url') final String? iconUrl,
    final int order,
  }) = _$AchievementImpl;

  factory _Achievement.fromJson(Map<String, dynamic> json) =
      _$AchievementImpl.fromJson;

  @override
  String get code;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(name: 'icon_url')
  String? get iconUrl;
  @override
  int get order;

  /// Create a copy of Achievement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AchievementImplCopyWith<_$AchievementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserAchievement _$UserAchievementFromJson(Map<String, dynamic> json) {
  return _UserAchievement.fromJson(json);
}

/// @nodoc
mixin _$UserAchievement {
  Achievement get achievement => throw _privateConstructorUsedError;
  @JsonKey(name: 'unlocked_at')
  String get unlockedAt => throw _privateConstructorUsedError;

  /// Serializes this UserAchievement to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserAchievementCopyWith<UserAchievement> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAchievementCopyWith<$Res> {
  factory $UserAchievementCopyWith(
    UserAchievement value,
    $Res Function(UserAchievement) then,
  ) = _$UserAchievementCopyWithImpl<$Res, UserAchievement>;
  @useResult
  $Res call({
    Achievement achievement,
    @JsonKey(name: 'unlocked_at') String unlockedAt,
  });

  $AchievementCopyWith<$Res> get achievement;
}

/// @nodoc
class _$UserAchievementCopyWithImpl<$Res, $Val extends UserAchievement>
    implements $UserAchievementCopyWith<$Res> {
  _$UserAchievementCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? achievement = null, Object? unlockedAt = null}) {
    return _then(
      _value.copyWith(
            achievement: null == achievement
                ? _value.achievement
                : achievement // ignore: cast_nullable_to_non_nullable
                      as Achievement,
            unlockedAt: null == unlockedAt
                ? _value.unlockedAt
                : unlockedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AchievementCopyWith<$Res> get achievement {
    return $AchievementCopyWith<$Res>(_value.achievement, (value) {
      return _then(_value.copyWith(achievement: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserAchievementImplCopyWith<$Res>
    implements $UserAchievementCopyWith<$Res> {
  factory _$$UserAchievementImplCopyWith(
    _$UserAchievementImpl value,
    $Res Function(_$UserAchievementImpl) then,
  ) = __$$UserAchievementImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Achievement achievement,
    @JsonKey(name: 'unlocked_at') String unlockedAt,
  });

  @override
  $AchievementCopyWith<$Res> get achievement;
}

/// @nodoc
class __$$UserAchievementImplCopyWithImpl<$Res>
    extends _$UserAchievementCopyWithImpl<$Res, _$UserAchievementImpl>
    implements _$$UserAchievementImplCopyWith<$Res> {
  __$$UserAchievementImplCopyWithImpl(
    _$UserAchievementImpl _value,
    $Res Function(_$UserAchievementImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? achievement = null, Object? unlockedAt = null}) {
    return _then(
      _$UserAchievementImpl(
        achievement: null == achievement
            ? _value.achievement
            : achievement // ignore: cast_nullable_to_non_nullable
                  as Achievement,
        unlockedAt: null == unlockedAt
            ? _value.unlockedAt
            : unlockedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAchievementImpl implements _UserAchievement {
  const _$UserAchievementImpl({
    required this.achievement,
    @JsonKey(name: 'unlocked_at') required this.unlockedAt,
  });

  factory _$UserAchievementImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAchievementImplFromJson(json);

  @override
  final Achievement achievement;
  @override
  @JsonKey(name: 'unlocked_at')
  final String unlockedAt;

  @override
  String toString() {
    return 'UserAchievement(achievement: $achievement, unlockedAt: $unlockedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAchievementImpl &&
            (identical(other.achievement, achievement) ||
                other.achievement == achievement) &&
            (identical(other.unlockedAt, unlockedAt) ||
                other.unlockedAt == unlockedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, achievement, unlockedAt);

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAchievementImplCopyWith<_$UserAchievementImpl> get copyWith =>
      __$$UserAchievementImplCopyWithImpl<_$UserAchievementImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAchievementImplToJson(this);
  }
}

abstract class _UserAchievement implements UserAchievement {
  const factory _UserAchievement({
    required final Achievement achievement,
    @JsonKey(name: 'unlocked_at') required final String unlockedAt,
  }) = _$UserAchievementImpl;

  factory _UserAchievement.fromJson(Map<String, dynamic> json) =
      _$UserAchievementImpl.fromJson;

  @override
  Achievement get achievement;
  @override
  @JsonKey(name: 'unlocked_at')
  String get unlockedAt;

  /// Create a copy of UserAchievement
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserAchievementImplCopyWith<_$UserAchievementImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AchievementWithStatus _$AchievementWithStatusFromJson(
  Map<String, dynamic> json,
) {
  return _AchievementWithStatus.fromJson(json);
}

/// @nodoc
mixin _$AchievementWithStatus {
  Achievement get achievement => throw _privateConstructorUsedError;
  @JsonKey(name: 'unlocked_at')
  String? get unlockedAt => throw _privateConstructorUsedError;

  /// Serializes this AchievementWithStatus to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AchievementWithStatusCopyWith<AchievementWithStatus> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AchievementWithStatusCopyWith<$Res> {
  factory $AchievementWithStatusCopyWith(
    AchievementWithStatus value,
    $Res Function(AchievementWithStatus) then,
  ) = _$AchievementWithStatusCopyWithImpl<$Res, AchievementWithStatus>;
  @useResult
  $Res call({
    Achievement achievement,
    @JsonKey(name: 'unlocked_at') String? unlockedAt,
  });

  $AchievementCopyWith<$Res> get achievement;
}

/// @nodoc
class _$AchievementWithStatusCopyWithImpl<
  $Res,
  $Val extends AchievementWithStatus
>
    implements $AchievementWithStatusCopyWith<$Res> {
  _$AchievementWithStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? achievement = null, Object? unlockedAt = freezed}) {
    return _then(
      _value.copyWith(
            achievement: null == achievement
                ? _value.achievement
                : achievement // ignore: cast_nullable_to_non_nullable
                      as Achievement,
            unlockedAt: freezed == unlockedAt
                ? _value.unlockedAt
                : unlockedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AchievementCopyWith<$Res> get achievement {
    return $AchievementCopyWith<$Res>(_value.achievement, (value) {
      return _then(_value.copyWith(achievement: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AchievementWithStatusImplCopyWith<$Res>
    implements $AchievementWithStatusCopyWith<$Res> {
  factory _$$AchievementWithStatusImplCopyWith(
    _$AchievementWithStatusImpl value,
    $Res Function(_$AchievementWithStatusImpl) then,
  ) = __$$AchievementWithStatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Achievement achievement,
    @JsonKey(name: 'unlocked_at') String? unlockedAt,
  });

  @override
  $AchievementCopyWith<$Res> get achievement;
}

/// @nodoc
class __$$AchievementWithStatusImplCopyWithImpl<$Res>
    extends
        _$AchievementWithStatusCopyWithImpl<$Res, _$AchievementWithStatusImpl>
    implements _$$AchievementWithStatusImplCopyWith<$Res> {
  __$$AchievementWithStatusImplCopyWithImpl(
    _$AchievementWithStatusImpl _value,
    $Res Function(_$AchievementWithStatusImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? achievement = null, Object? unlockedAt = freezed}) {
    return _then(
      _$AchievementWithStatusImpl(
        achievement: null == achievement
            ? _value.achievement
            : achievement // ignore: cast_nullable_to_non_nullable
                  as Achievement,
        unlockedAt: freezed == unlockedAt
            ? _value.unlockedAt
            : unlockedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AchievementWithStatusImpl implements _AchievementWithStatus {
  const _$AchievementWithStatusImpl({
    required this.achievement,
    @JsonKey(name: 'unlocked_at') this.unlockedAt,
  });

  factory _$AchievementWithStatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$AchievementWithStatusImplFromJson(json);

  @override
  final Achievement achievement;
  @override
  @JsonKey(name: 'unlocked_at')
  final String? unlockedAt;

  @override
  String toString() {
    return 'AchievementWithStatus(achievement: $achievement, unlockedAt: $unlockedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AchievementWithStatusImpl &&
            (identical(other.achievement, achievement) ||
                other.achievement == achievement) &&
            (identical(other.unlockedAt, unlockedAt) ||
                other.unlockedAt == unlockedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, achievement, unlockedAt);

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AchievementWithStatusImplCopyWith<_$AchievementWithStatusImpl>
  get copyWith =>
      __$$AchievementWithStatusImplCopyWithImpl<_$AchievementWithStatusImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AchievementWithStatusImplToJson(this);
  }
}

abstract class _AchievementWithStatus implements AchievementWithStatus {
  const factory _AchievementWithStatus({
    required final Achievement achievement,
    @JsonKey(name: 'unlocked_at') final String? unlockedAt,
  }) = _$AchievementWithStatusImpl;

  factory _AchievementWithStatus.fromJson(Map<String, dynamic> json) =
      _$AchievementWithStatusImpl.fromJson;

  @override
  Achievement get achievement;
  @override
  @JsonKey(name: 'unlocked_at')
  String? get unlockedAt;

  /// Create a copy of AchievementWithStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AchievementWithStatusImplCopyWith<_$AchievementWithStatusImpl>
  get copyWith => throw _privateConstructorUsedError;
}
