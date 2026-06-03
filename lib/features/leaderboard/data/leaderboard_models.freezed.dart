// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LeaderboardRow _$LeaderboardRowFromJson(Map<String, dynamic> json) {
  return _LeaderboardRow.fromJson(json);
}

/// @nodoc
mixin _$LeaderboardRow {
  int get rank => throw _privateConstructorUsedError;
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String get avatarUrl => throw _privateConstructorUsedError;
  int get points => throw _privateConstructorUsedError;
  UserStatus? get status => throw _privateConstructorUsedError;

  /// Serializes this LeaderboardRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaderboardRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaderboardRowCopyWith<LeaderboardRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaderboardRowCopyWith<$Res> {
  factory $LeaderboardRowCopyWith(
    LeaderboardRow value,
    $Res Function(LeaderboardRow) then,
  ) = _$LeaderboardRowCopyWithImpl<$Res, LeaderboardRow>;
  @useResult
  $Res call({
    int rank,
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    int points,
    UserStatus? status,
  });

  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$LeaderboardRowCopyWithImpl<$Res, $Val extends LeaderboardRow>
    implements $LeaderboardRowCopyWith<$Res> {
  _$LeaderboardRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaderboardRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? points = null,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            rank: null == rank
                ? _value.rank
                : rank // ignore: cast_nullable_to_non_nullable
                      as int,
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
            points: null == points
                ? _value.points
                : points // ignore: cast_nullable_to_non_nullable
                      as int,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UserStatus?,
          )
          as $Val,
    );
  }

  /// Create a copy of LeaderboardRow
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
abstract class _$$LeaderboardRowImplCopyWith<$Res>
    implements $LeaderboardRowCopyWith<$Res> {
  factory _$$LeaderboardRowImplCopyWith(
    _$LeaderboardRowImpl value,
    $Res Function(_$LeaderboardRowImpl) then,
  ) = __$$LeaderboardRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int rank,
    int id,
    @JsonKey(name: 'display_name') String displayName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
    int points,
    UserStatus? status,
  });

  @override
  $UserStatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$LeaderboardRowImplCopyWithImpl<$Res>
    extends _$LeaderboardRowCopyWithImpl<$Res, _$LeaderboardRowImpl>
    implements _$$LeaderboardRowImplCopyWith<$Res> {
  __$$LeaderboardRowImplCopyWithImpl(
    _$LeaderboardRowImpl _value,
    $Res Function(_$LeaderboardRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LeaderboardRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rank = null,
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = null,
    Object? points = null,
    Object? status = freezed,
  }) {
    return _then(
      _$LeaderboardRowImpl(
        rank: null == rank
            ? _value.rank
            : rank // ignore: cast_nullable_to_non_nullable
                  as int,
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
        points: null == points
            ? _value.points
            : points // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$LeaderboardRowImpl implements _LeaderboardRow {
  const _$LeaderboardRowImpl({
    required this.rank,
    required this.id,
    @JsonKey(name: 'display_name') this.displayName = '',
    @JsonKey(name: 'avatar_url') this.avatarUrl = '',
    this.points = 0,
    this.status,
  });

  factory _$LeaderboardRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaderboardRowImplFromJson(json);

  @override
  final int rank;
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
  final int points;
  @override
  final UserStatus? status;

  @override
  String toString() {
    return 'LeaderboardRow(rank: $rank, id: $id, displayName: $displayName, avatarUrl: $avatarUrl, points: $points, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaderboardRowImpl &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.points, points) || other.points == points) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    rank,
    id,
    displayName,
    avatarUrl,
    points,
    status,
  );

  /// Create a copy of LeaderboardRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaderboardRowImplCopyWith<_$LeaderboardRowImpl> get copyWith =>
      __$$LeaderboardRowImplCopyWithImpl<_$LeaderboardRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaderboardRowImplToJson(this);
  }
}

abstract class _LeaderboardRow implements LeaderboardRow {
  const factory _LeaderboardRow({
    required final int rank,
    required final int id,
    @JsonKey(name: 'display_name') final String displayName,
    @JsonKey(name: 'avatar_url') final String avatarUrl,
    final int points,
    final UserStatus? status,
  }) = _$LeaderboardRowImpl;

  factory _LeaderboardRow.fromJson(Map<String, dynamic> json) =
      _$LeaderboardRowImpl.fromJson;

  @override
  int get rank;
  @override
  int get id;
  @override
  @JsonKey(name: 'display_name')
  String get displayName;
  @override
  @JsonKey(name: 'avatar_url')
  String get avatarUrl;
  @override
  int get points;
  @override
  UserStatus? get status;

  /// Create a copy of LeaderboardRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaderboardRowImplCopyWith<_$LeaderboardRowImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LeaderboardPage {
  int? get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<LeaderboardRow> get results => throw _privateConstructorUsedError;

  /// Create a copy of LeaderboardPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaderboardPageCopyWith<LeaderboardPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaderboardPageCopyWith<$Res> {
  factory $LeaderboardPageCopyWith(
    LeaderboardPage value,
    $Res Function(LeaderboardPage) then,
  ) = _$LeaderboardPageCopyWithImpl<$Res, LeaderboardPage>;
  @useResult
  $Res call({
    int? count,
    String? next,
    String? previous,
    List<LeaderboardRow> results,
  });
}

/// @nodoc
class _$LeaderboardPageCopyWithImpl<$Res, $Val extends LeaderboardPage>
    implements $LeaderboardPageCopyWith<$Res> {
  _$LeaderboardPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaderboardPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _value.copyWith(
            count: freezed == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int?,
            next: freezed == next
                ? _value.next
                : next // ignore: cast_nullable_to_non_nullable
                      as String?,
            previous: freezed == previous
                ? _value.previous
                : previous // ignore: cast_nullable_to_non_nullable
                      as String?,
            results: null == results
                ? _value.results
                : results // ignore: cast_nullable_to_non_nullable
                      as List<LeaderboardRow>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LeaderboardPageImplCopyWith<$Res>
    implements $LeaderboardPageCopyWith<$Res> {
  factory _$$LeaderboardPageImplCopyWith(
    _$LeaderboardPageImpl value,
    $Res Function(_$LeaderboardPageImpl) then,
  ) = __$$LeaderboardPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? count,
    String? next,
    String? previous,
    List<LeaderboardRow> results,
  });
}

/// @nodoc
class __$$LeaderboardPageImplCopyWithImpl<$Res>
    extends _$LeaderboardPageCopyWithImpl<$Res, _$LeaderboardPageImpl>
    implements _$$LeaderboardPageImplCopyWith<$Res> {
  __$$LeaderboardPageImplCopyWithImpl(
    _$LeaderboardPageImpl _value,
    $Res Function(_$LeaderboardPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LeaderboardPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _$LeaderboardPageImpl(
        count: freezed == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int?,
        next: freezed == next
            ? _value.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        previous: freezed == previous
            ? _value.previous
            : previous // ignore: cast_nullable_to_non_nullable
                  as String?,
        results: null == results
            ? _value._results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<LeaderboardRow>,
      ),
    );
  }
}

/// @nodoc

class _$LeaderboardPageImpl implements _LeaderboardPage {
  const _$LeaderboardPageImpl({
    this.count,
    this.next,
    this.previous,
    final List<LeaderboardRow> results = const <LeaderboardRow>[],
  }) : _results = results;

  @override
  final int? count;
  @override
  final String? next;
  @override
  final String? previous;
  final List<LeaderboardRow> _results;
  @override
  @JsonKey()
  List<LeaderboardRow> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'LeaderboardPage(count: $count, next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaderboardPageImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    next,
    previous,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of LeaderboardPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaderboardPageImplCopyWith<_$LeaderboardPageImpl> get copyWith =>
      __$$LeaderboardPageImplCopyWithImpl<_$LeaderboardPageImpl>(
        this,
        _$identity,
      );
}

abstract class _LeaderboardPage implements LeaderboardPage {
  const factory _LeaderboardPage({
    final int? count,
    final String? next,
    final String? previous,
    final List<LeaderboardRow> results,
  }) = _$LeaderboardPageImpl;

  @override
  int? get count;
  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<LeaderboardRow> get results;

  /// Create a copy of LeaderboardPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaderboardPageImplCopyWith<_$LeaderboardPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
