// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'points_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PointsTransaction _$PointsTransactionFromJson(Map<String, dynamic> json) {
  return _PointsTransaction.fromJson(json);
}

/// @nodoc
mixin _$PointsTransaction {
  int get id => throw _privateConstructorUsedError;
  int get delta => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  @JsonKey(name: 'ref_type')
  String get refType => throw _privateConstructorUsedError;
  @JsonKey(name: 'ref_id')
  int? get refId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;

  /// Serializes this PointsTransaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PointsTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PointsTransactionCopyWith<PointsTransaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PointsTransactionCopyWith<$Res> {
  factory $PointsTransactionCopyWith(
    PointsTransaction value,
    $Res Function(PointsTransaction) then,
  ) = _$PointsTransactionCopyWithImpl<$Res, PointsTransaction>;
  @useResult
  $Res call({
    int id,
    int delta,
    String reason,
    @JsonKey(name: 'ref_type') String refType,
    @JsonKey(name: 'ref_id') int? refId,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class _$PointsTransactionCopyWithImpl<$Res, $Val extends PointsTransaction>
    implements $PointsTransactionCopyWith<$Res> {
  _$PointsTransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PointsTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? delta = null,
    Object? reason = null,
    Object? refType = null,
    Object? refId = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            delta: null == delta
                ? _value.delta
                : delta // ignore: cast_nullable_to_non_nullable
                      as int,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
            refType: null == refType
                ? _value.refType
                : refType // ignore: cast_nullable_to_non_nullable
                      as String,
            refId: freezed == refId
                ? _value.refId
                : refId // ignore: cast_nullable_to_non_nullable
                      as int?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PointsTransactionImplCopyWith<$Res>
    implements $PointsTransactionCopyWith<$Res> {
  factory _$$PointsTransactionImplCopyWith(
    _$PointsTransactionImpl value,
    $Res Function(_$PointsTransactionImpl) then,
  ) = __$$PointsTransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int delta,
    String reason,
    @JsonKey(name: 'ref_type') String refType,
    @JsonKey(name: 'ref_id') int? refId,
    @JsonKey(name: 'created_at') String createdAt,
  });
}

/// @nodoc
class __$$PointsTransactionImplCopyWithImpl<$Res>
    extends _$PointsTransactionCopyWithImpl<$Res, _$PointsTransactionImpl>
    implements _$$PointsTransactionImplCopyWith<$Res> {
  __$$PointsTransactionImplCopyWithImpl(
    _$PointsTransactionImpl _value,
    $Res Function(_$PointsTransactionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PointsTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? delta = null,
    Object? reason = null,
    Object? refType = null,
    Object? refId = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$PointsTransactionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        delta: null == delta
            ? _value.delta
            : delta // ignore: cast_nullable_to_non_nullable
                  as int,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        refType: null == refType
            ? _value.refType
            : refType // ignore: cast_nullable_to_non_nullable
                  as String,
        refId: freezed == refId
            ? _value.refId
            : refId // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PointsTransactionImpl implements _PointsTransaction {
  const _$PointsTransactionImpl({
    required this.id,
    required this.delta,
    required this.reason,
    @JsonKey(name: 'ref_type') this.refType = '',
    @JsonKey(name: 'ref_id') this.refId,
    @JsonKey(name: 'created_at') required this.createdAt,
  });

  factory _$PointsTransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$PointsTransactionImplFromJson(json);

  @override
  final int id;
  @override
  final int delta;
  @override
  final String reason;
  @override
  @JsonKey(name: 'ref_type')
  final String refType;
  @override
  @JsonKey(name: 'ref_id')
  final int? refId;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  @override
  String toString() {
    return 'PointsTransaction(id: $id, delta: $delta, reason: $reason, refType: $refType, refId: $refId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PointsTransactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.delta, delta) || other.delta == delta) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.refType, refType) || other.refType == refType) &&
            (identical(other.refId, refId) || other.refId == refId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, delta, reason, refType, refId, createdAt);

  /// Create a copy of PointsTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PointsTransactionImplCopyWith<_$PointsTransactionImpl> get copyWith =>
      __$$PointsTransactionImplCopyWithImpl<_$PointsTransactionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PointsTransactionImplToJson(this);
  }
}

abstract class _PointsTransaction implements PointsTransaction {
  const factory _PointsTransaction({
    required final int id,
    required final int delta,
    required final String reason,
    @JsonKey(name: 'ref_type') final String refType,
    @JsonKey(name: 'ref_id') final int? refId,
    @JsonKey(name: 'created_at') required final String createdAt,
  }) = _$PointsTransactionImpl;

  factory _PointsTransaction.fromJson(Map<String, dynamic> json) =
      _$PointsTransactionImpl.fromJson;

  @override
  int get id;
  @override
  int get delta;
  @override
  String get reason;
  @override
  @JsonKey(name: 'ref_type')
  String get refType;
  @override
  @JsonKey(name: 'ref_id')
  int? get refId;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of PointsTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PointsTransactionImplCopyWith<_$PointsTransactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PointsPage _$PointsPageFromJson(Map<String, dynamic> json) {
  return _PointsPage.fromJson(json);
}

/// @nodoc
mixin _$PointsPage {
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<PointsTransaction> get results => throw _privateConstructorUsedError;

  /// Serializes this PointsPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PointsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PointsPageCopyWith<PointsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PointsPageCopyWith<$Res> {
  factory $PointsPageCopyWith(
    PointsPage value,
    $Res Function(PointsPage) then,
  ) = _$PointsPageCopyWithImpl<$Res, PointsPage>;
  @useResult
  $Res call({String? next, String? previous, List<PointsTransaction> results});
}

/// @nodoc
class _$PointsPageCopyWithImpl<$Res, $Val extends PointsPage>
    implements $PointsPageCopyWith<$Res> {
  _$PointsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PointsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _value.copyWith(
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
                      as List<PointsTransaction>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PointsPageImplCopyWith<$Res>
    implements $PointsPageCopyWith<$Res> {
  factory _$$PointsPageImplCopyWith(
    _$PointsPageImpl value,
    $Res Function(_$PointsPageImpl) then,
  ) = __$$PointsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? next, String? previous, List<PointsTransaction> results});
}

/// @nodoc
class __$$PointsPageImplCopyWithImpl<$Res>
    extends _$PointsPageCopyWithImpl<$Res, _$PointsPageImpl>
    implements _$$PointsPageImplCopyWith<$Res> {
  __$$PointsPageImplCopyWithImpl(
    _$PointsPageImpl _value,
    $Res Function(_$PointsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PointsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _$PointsPageImpl(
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
                  as List<PointsTransaction>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PointsPageImpl implements _PointsPage {
  const _$PointsPageImpl({
    this.next,
    this.previous,
    final List<PointsTransaction> results = const <PointsTransaction>[],
  }) : _results = results;

  factory _$PointsPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$PointsPageImplFromJson(json);

  @override
  final String? next;
  @override
  final String? previous;
  final List<PointsTransaction> _results;
  @override
  @JsonKey()
  List<PointsTransaction> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'PointsPage(next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PointsPageImpl &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    next,
    previous,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of PointsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PointsPageImplCopyWith<_$PointsPageImpl> get copyWith =>
      __$$PointsPageImplCopyWithImpl<_$PointsPageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PointsPageImplToJson(this);
  }
}

abstract class _PointsPage implements PointsPage {
  const factory _PointsPage({
    final String? next,
    final String? previous,
    final List<PointsTransaction> results,
  }) = _$PointsPageImpl;

  factory _PointsPage.fromJson(Map<String, dynamic> json) =
      _$PointsPageImpl.fromJson;

  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<PointsTransaction> get results;

  /// Create a copy of PointsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PointsPageImplCopyWith<_$PointsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
