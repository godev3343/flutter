// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkin_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CheckinAuthor {
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;

  /// Create a copy of CheckinAuthor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckinAuthorCopyWith<CheckinAuthor> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinAuthorCopyWith<$Res> {
  factory $CheckinAuthorCopyWith(
    CheckinAuthor value,
    $Res Function(CheckinAuthor) then,
  ) = _$CheckinAuthorCopyWithImpl<$Res, CheckinAuthor>;
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class _$CheckinAuthorCopyWithImpl<$Res, $Val extends CheckinAuthor>
    implements $CheckinAuthorCopyWith<$Res> {
  _$CheckinAuthorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckinAuthor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            displayName: null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                      as String,
            avatarUrl: freezed == avatarUrl
                ? _value.avatarUrl
                : avatarUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckinAuthorImplCopyWith<$Res>
    implements $CheckinAuthorCopyWith<$Res> {
  factory _$$CheckinAuthorImplCopyWith(
    _$CheckinAuthorImpl value,
    $Res Function(_$CheckinAuthorImpl) then,
  ) = __$$CheckinAuthorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class __$$CheckinAuthorImplCopyWithImpl<$Res>
    extends _$CheckinAuthorCopyWithImpl<$Res, _$CheckinAuthorImpl>
    implements _$$CheckinAuthorImplCopyWith<$Res> {
  __$$CheckinAuthorImplCopyWithImpl(
    _$CheckinAuthorImpl _value,
    $Res Function(_$CheckinAuthorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckinAuthor
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _$CheckinAuthorImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        displayName: null == displayName
            ? _value.displayName
            : displayName // ignore: cast_nullable_to_non_nullable
                  as String,
        avatarUrl: freezed == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$CheckinAuthorImpl implements _CheckinAuthor {
  const _$CheckinAuthorImpl({
    required this.id,
    this.displayName = '',
    this.avatarUrl,
  });

  @override
  final String id;
  @override
  @JsonKey()
  final String displayName;
  @override
  final String? avatarUrl;

  @override
  String toString() {
    return 'CheckinAuthor(id: $id, displayName: $displayName, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinAuthorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, displayName, avatarUrl);

  /// Create a copy of CheckinAuthor
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinAuthorImplCopyWith<_$CheckinAuthorImpl> get copyWith =>
      __$$CheckinAuthorImplCopyWithImpl<_$CheckinAuthorImpl>(this, _$identity);
}

abstract class _CheckinAuthor implements CheckinAuthor {
  const factory _CheckinAuthor({
    required final String id,
    final String displayName,
    final String? avatarUrl,
  }) = _$CheckinAuthorImpl;

  @override
  String get id;
  @override
  String get displayName;
  @override
  String? get avatarUrl;

  /// Create a copy of CheckinAuthor
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckinAuthorImplCopyWith<_$CheckinAuthorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CheckinPlace {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Create a copy of CheckinPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckinPlaceCopyWith<CheckinPlace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinPlaceCopyWith<$Res> {
  factory $CheckinPlaceCopyWith(
    CheckinPlace value,
    $Res Function(CheckinPlace) then,
  ) = _$CheckinPlaceCopyWithImpl<$Res, CheckinPlace>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$CheckinPlaceCopyWithImpl<$Res, $Val extends CheckinPlace>
    implements $CheckinPlaceCopyWith<$Res> {
  _$CheckinPlaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckinPlace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckinPlaceImplCopyWith<$Res>
    implements $CheckinPlaceCopyWith<$Res> {
  factory _$$CheckinPlaceImplCopyWith(
    _$CheckinPlaceImpl value,
    $Res Function(_$CheckinPlaceImpl) then,
  ) = __$$CheckinPlaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$CheckinPlaceImplCopyWithImpl<$Res>
    extends _$CheckinPlaceCopyWithImpl<$Res, _$CheckinPlaceImpl>
    implements _$$CheckinPlaceImplCopyWith<$Res> {
  __$$CheckinPlaceImplCopyWithImpl(
    _$CheckinPlaceImpl _value,
    $Res Function(_$CheckinPlaceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckinPlace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$CheckinPlaceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$CheckinPlaceImpl implements _CheckinPlace {
  const _$CheckinPlaceImpl({required this.id, this.name = ''});

  @override
  final String id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'CheckinPlace(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinPlaceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of CheckinPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinPlaceImplCopyWith<_$CheckinPlaceImpl> get copyWith =>
      __$$CheckinPlaceImplCopyWithImpl<_$CheckinPlaceImpl>(this, _$identity);
}

abstract class _CheckinPlace implements CheckinPlace {
  const factory _CheckinPlace({required final String id, final String name}) =
      _$CheckinPlaceImpl;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of CheckinPlace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckinPlaceImplCopyWith<_$CheckinPlaceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CheckIn {
  String get id => throw _privateConstructorUsedError;
  CheckinPlace get place => throw _privateConstructorUsedError;
  CheckinAuthor get author => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  int get likesCount => throw _privateConstructorUsedError;
  bool get isLiked => throw _privateConstructorUsedError;

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckInCopyWith<CheckIn> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInCopyWith<$Res> {
  factory $CheckInCopyWith(CheckIn value, $Res Function(CheckIn) then) =
      _$CheckInCopyWithImpl<$Res, CheckIn>;
  @useResult
  $Res call({
    String id,
    CheckinPlace place,
    CheckinAuthor author,
    String? comment,
    String? photoUrl,
    String createdAt,
    int likesCount,
    bool isLiked,
  });

  $CheckinPlaceCopyWith<$Res> get place;
  $CheckinAuthorCopyWith<$Res> get author;
}

/// @nodoc
class _$CheckInCopyWithImpl<$Res, $Val extends CheckIn>
    implements $CheckInCopyWith<$Res> {
  _$CheckInCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? place = null,
    Object? author = null,
    Object? comment = freezed,
    Object? photoUrl = freezed,
    Object? createdAt = null,
    Object? likesCount = null,
    Object? isLiked = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            place: null == place
                ? _value.place
                : place // ignore: cast_nullable_to_non_nullable
                      as CheckinPlace,
            author: null == author
                ? _value.author
                : author // ignore: cast_nullable_to_non_nullable
                      as CheckinAuthor,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            photoUrl: freezed == photoUrl
                ? _value.photoUrl
                : photoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            likesCount: null == likesCount
                ? _value.likesCount
                : likesCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isLiked: null == isLiked
                ? _value.isLiked
                : isLiked // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CheckinPlaceCopyWith<$Res> get place {
    return $CheckinPlaceCopyWith<$Res>(_value.place, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CheckinAuthorCopyWith<$Res> get author {
    return $CheckinAuthorCopyWith<$Res>(_value.author, (value) {
      return _then(_value.copyWith(author: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CheckInImplCopyWith<$Res> implements $CheckInCopyWith<$Res> {
  factory _$$CheckInImplCopyWith(
    _$CheckInImpl value,
    $Res Function(_$CheckInImpl) then,
  ) = __$$CheckInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    CheckinPlace place,
    CheckinAuthor author,
    String? comment,
    String? photoUrl,
    String createdAt,
    int likesCount,
    bool isLiked,
  });

  @override
  $CheckinPlaceCopyWith<$Res> get place;
  @override
  $CheckinAuthorCopyWith<$Res> get author;
}

/// @nodoc
class __$$CheckInImplCopyWithImpl<$Res>
    extends _$CheckInCopyWithImpl<$Res, _$CheckInImpl>
    implements _$$CheckInImplCopyWith<$Res> {
  __$$CheckInImplCopyWithImpl(
    _$CheckInImpl _value,
    $Res Function(_$CheckInImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? place = null,
    Object? author = null,
    Object? comment = freezed,
    Object? photoUrl = freezed,
    Object? createdAt = null,
    Object? likesCount = null,
    Object? isLiked = null,
  }) {
    return _then(
      _$CheckInImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        place: null == place
            ? _value.place
            : place // ignore: cast_nullable_to_non_nullable
                  as CheckinPlace,
        author: null == author
            ? _value.author
            : author // ignore: cast_nullable_to_non_nullable
                  as CheckinAuthor,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        photoUrl: freezed == photoUrl
            ? _value.photoUrl
            : photoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        likesCount: null == likesCount
            ? _value.likesCount
            : likesCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isLiked: null == isLiked
            ? _value.isLiked
            : isLiked // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$CheckInImpl implements _CheckIn {
  const _$CheckInImpl({
    required this.id,
    required this.place,
    required this.author,
    this.comment,
    this.photoUrl,
    required this.createdAt,
    this.likesCount = 0,
    this.isLiked = false,
  });

  @override
  final String id;
  @override
  final CheckinPlace place;
  @override
  final CheckinAuthor author;
  @override
  final String? comment;
  @override
  final String? photoUrl;
  @override
  final String createdAt;
  @override
  @JsonKey()
  final int likesCount;
  @override
  @JsonKey()
  final bool isLiked;

  @override
  String toString() {
    return 'CheckIn(id: $id, place: $place, author: $author, comment: $comment, photoUrl: $photoUrl, createdAt: $createdAt, likesCount: $likesCount, isLiked: $isLiked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    place,
    author,
    comment,
    photoUrl,
    createdAt,
    likesCount,
    isLiked,
  );

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInImplCopyWith<_$CheckInImpl> get copyWith =>
      __$$CheckInImplCopyWithImpl<_$CheckInImpl>(this, _$identity);
}

abstract class _CheckIn implements CheckIn {
  const factory _CheckIn({
    required final String id,
    required final CheckinPlace place,
    required final CheckinAuthor author,
    final String? comment,
    final String? photoUrl,
    required final String createdAt,
    final int likesCount,
    final bool isLiked,
  }) = _$CheckInImpl;

  @override
  String get id;
  @override
  CheckinPlace get place;
  @override
  CheckinAuthor get author;
  @override
  String? get comment;
  @override
  String? get photoUrl;
  @override
  String get createdAt;
  @override
  int get likesCount;
  @override
  bool get isLiked;

  /// Create a copy of CheckIn
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckInImplCopyWith<_$CheckInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CheckinsPage {
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<CheckIn> get results => throw _privateConstructorUsedError;

  /// Create a copy of CheckinsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckinsPageCopyWith<CheckinsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckinsPageCopyWith<$Res> {
  factory $CheckinsPageCopyWith(
    CheckinsPage value,
    $Res Function(CheckinsPage) then,
  ) = _$CheckinsPageCopyWithImpl<$Res, CheckinsPage>;
  @useResult
  $Res call({String? next, String? previous, List<CheckIn> results});
}

/// @nodoc
class _$CheckinsPageCopyWithImpl<$Res, $Val extends CheckinsPage>
    implements $CheckinsPageCopyWith<$Res> {
  _$CheckinsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckinsPage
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
                      as List<CheckIn>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CheckinsPageImplCopyWith<$Res>
    implements $CheckinsPageCopyWith<$Res> {
  factory _$$CheckinsPageImplCopyWith(
    _$CheckinsPageImpl value,
    $Res Function(_$CheckinsPageImpl) then,
  ) = __$$CheckinsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? next, String? previous, List<CheckIn> results});
}

/// @nodoc
class __$$CheckinsPageImplCopyWithImpl<$Res>
    extends _$CheckinsPageCopyWithImpl<$Res, _$CheckinsPageImpl>
    implements _$$CheckinsPageImplCopyWith<$Res> {
  __$$CheckinsPageImplCopyWithImpl(
    _$CheckinsPageImpl _value,
    $Res Function(_$CheckinsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CheckinsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _$CheckinsPageImpl(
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
                  as List<CheckIn>,
      ),
    );
  }
}

/// @nodoc

class _$CheckinsPageImpl implements _CheckinsPage {
  const _$CheckinsPageImpl({
    this.next,
    this.previous,
    final List<CheckIn> results = const <CheckIn>[],
  }) : _results = results;

  @override
  final String? next;
  @override
  final String? previous;
  final List<CheckIn> _results;
  @override
  @JsonKey()
  List<CheckIn> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'CheckinsPage(next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckinsPageImpl &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    next,
    previous,
    const DeepCollectionEquality().hash(_results),
  );

  /// Create a copy of CheckinsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckinsPageImplCopyWith<_$CheckinsPageImpl> get copyWith =>
      __$$CheckinsPageImplCopyWithImpl<_$CheckinsPageImpl>(this, _$identity);
}

abstract class _CheckinsPage implements CheckinsPage {
  const factory _CheckinsPage({
    final String? next,
    final String? previous,
    final List<CheckIn> results,
  }) = _$CheckinsPageImpl;

  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<CheckIn> get results;

  /// Create a copy of CheckinsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckinsPageImplCopyWith<_$CheckinsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
