// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ReviewUser {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'public_name')
  String get publicName => throw _privateConstructorUsedError; // Бэк отдаёт "" для юзеров без аватара; null/undefined → "" (как в вебе).
  @JsonKey(name: 'avatar_url')
  String get avatarUrl => throw _privateConstructorUsedError;

  /// Create a copy of ReviewUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewUserCopyWith<ReviewUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewUserCopyWith<$Res> {
  factory $ReviewUserCopyWith(
    ReviewUser value,
    $Res Function(ReviewUser) then,
  ) = _$ReviewUserCopyWithImpl<$Res, ReviewUser>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'public_name') String publicName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
  });
}

/// @nodoc
class _$ReviewUserCopyWithImpl<$Res, $Val extends ReviewUser>
    implements $ReviewUserCopyWith<$Res> {
  _$ReviewUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReviewUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? publicName = null,
    Object? avatarUrl = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            publicName: null == publicName
                ? _value.publicName
                : publicName // ignore: cast_nullable_to_non_nullable
                      as String,
            avatarUrl: null == avatarUrl
                ? _value.avatarUrl
                : avatarUrl // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReviewUserImplCopyWith<$Res>
    implements $ReviewUserCopyWith<$Res> {
  factory _$$ReviewUserImplCopyWith(
    _$ReviewUserImpl value,
    $Res Function(_$ReviewUserImpl) then,
  ) = __$$ReviewUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'public_name') String publicName,
    @JsonKey(name: 'avatar_url') String avatarUrl,
  });
}

/// @nodoc
class __$$ReviewUserImplCopyWithImpl<$Res>
    extends _$ReviewUserCopyWithImpl<$Res, _$ReviewUserImpl>
    implements _$$ReviewUserImplCopyWith<$Res> {
  __$$ReviewUserImplCopyWithImpl(
    _$ReviewUserImpl _value,
    $Res Function(_$ReviewUserImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReviewUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? publicName = null,
    Object? avatarUrl = null,
  }) {
    return _then(
      _$ReviewUserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        publicName: null == publicName
            ? _value.publicName
            : publicName // ignore: cast_nullable_to_non_nullable
                  as String,
        avatarUrl: null == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ReviewUserImpl implements _ReviewUser {
  const _$ReviewUserImpl({
    required this.id,
    @JsonKey(name: 'public_name') this.publicName = '',
    @JsonKey(name: 'avatar_url') this.avatarUrl = '',
  });

  @override
  final String id;
  @override
  @JsonKey(name: 'public_name')
  final String publicName;
  // Бэк отдаёт "" для юзеров без аватара; null/undefined → "" (как в вебе).
  @override
  @JsonKey(name: 'avatar_url')
  final String avatarUrl;

  @override
  String toString() {
    return 'ReviewUser(id: $id, publicName: $publicName, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.publicName, publicName) ||
                other.publicName == publicName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, publicName, avatarUrl);

  /// Create a copy of ReviewUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewUserImplCopyWith<_$ReviewUserImpl> get copyWith =>
      __$$ReviewUserImplCopyWithImpl<_$ReviewUserImpl>(this, _$identity);
}

abstract class _ReviewUser implements ReviewUser {
  const factory _ReviewUser({
    required final String id,
    @JsonKey(name: 'public_name') final String publicName,
    @JsonKey(name: 'avatar_url') final String avatarUrl,
  }) = _$ReviewUserImpl;

  @override
  String get id;
  @override
  @JsonKey(name: 'public_name')
  String get publicName; // Бэк отдаёт "" для юзеров без аватара; null/undefined → "" (как в вебе).
  @override
  @JsonKey(name: 'avatar_url')
  String get avatarUrl;

  /// Create a copy of ReviewUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewUserImplCopyWith<_$ReviewUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$Review {
  String get id => throw _privateConstructorUsedError;
  int get rating => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  ReviewUser get user => throw _privateConstructorUsedError;
  @JsonKey(name: 'photo_url')
  String? get photoUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'likes_count')
  int get likesCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool get isLiked => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_mine')
  bool get isMine => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewCopyWith<Review> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewCopyWith<$Res> {
  factory $ReviewCopyWith(Review value, $Res Function(Review) then) =
      _$ReviewCopyWithImpl<$Res, Review>;
  @useResult
  $Res call({
    String id,
    int rating,
    String text,
    ReviewUser user,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'likes_count') int likesCount,
    @JsonKey(name: 'is_liked') bool isLiked,
    @JsonKey(name: 'is_mine') bool isMine,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'updated_at') String updatedAt,
  });

  $ReviewUserCopyWith<$Res> get user;
}

/// @nodoc
class _$ReviewCopyWithImpl<$Res, $Val extends Review>
    implements $ReviewCopyWith<$Res> {
  _$ReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rating = null,
    Object? text = null,
    Object? user = null,
    Object? photoUrl = freezed,
    Object? likesCount = null,
    Object? isLiked = null,
    Object? isMine = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as ReviewUser,
            photoUrl: freezed == photoUrl
                ? _value.photoUrl
                : photoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            likesCount: null == likesCount
                ? _value.likesCount
                : likesCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isLiked: null == isLiked
                ? _value.isLiked
                : isLiked // ignore: cast_nullable_to_non_nullable
                      as bool,
            isMine: null == isMine
                ? _value.isMine
                : isMine // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReviewUserCopyWith<$Res> get user {
    return $ReviewUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReviewImplCopyWith<$Res> implements $ReviewCopyWith<$Res> {
  factory _$$ReviewImplCopyWith(
    _$ReviewImpl value,
    $Res Function(_$ReviewImpl) then,
  ) = __$$ReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    int rating,
    String text,
    ReviewUser user,
    @JsonKey(name: 'photo_url') String? photoUrl,
    @JsonKey(name: 'likes_count') int likesCount,
    @JsonKey(name: 'is_liked') bool isLiked,
    @JsonKey(name: 'is_mine') bool isMine,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'updated_at') String updatedAt,
  });

  @override
  $ReviewUserCopyWith<$Res> get user;
}

/// @nodoc
class __$$ReviewImplCopyWithImpl<$Res>
    extends _$ReviewCopyWithImpl<$Res, _$ReviewImpl>
    implements _$$ReviewImplCopyWith<$Res> {
  __$$ReviewImplCopyWithImpl(
    _$ReviewImpl _value,
    $Res Function(_$ReviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rating = null,
    Object? text = null,
    Object? user = null,
    Object? photoUrl = freezed,
    Object? likesCount = null,
    Object? isLiked = null,
    Object? isMine = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$ReviewImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as ReviewUser,
        photoUrl: freezed == photoUrl
            ? _value.photoUrl
            : photoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        likesCount: null == likesCount
            ? _value.likesCount
            : likesCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isLiked: null == isLiked
            ? _value.isLiked
            : isLiked // ignore: cast_nullable_to_non_nullable
                  as bool,
        isMine: null == isMine
            ? _value.isMine
            : isMine // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$ReviewImpl implements _Review {
  const _$ReviewImpl({
    required this.id,
    required this.rating,
    this.text = '',
    required this.user,
    @JsonKey(name: 'photo_url') this.photoUrl,
    @JsonKey(name: 'likes_count') this.likesCount = 0,
    @JsonKey(name: 'is_liked') this.isLiked = false,
    @JsonKey(name: 'is_mine') this.isMine = false,
    @JsonKey(name: 'created_at') this.createdAt = '',
    @JsonKey(name: 'updated_at') this.updatedAt = '',
  });

  @override
  final String id;
  @override
  final int rating;
  @override
  @JsonKey()
  final String text;
  @override
  final ReviewUser user;
  @override
  @JsonKey(name: 'photo_url')
  final String? photoUrl;
  @override
  @JsonKey(name: 'likes_count')
  final int likesCount;
  @override
  @JsonKey(name: 'is_liked')
  final bool isLiked;
  @override
  @JsonKey(name: 'is_mine')
  final bool isMine;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @override
  String toString() {
    return 'Review(id: $id, rating: $rating, text: $text, user: $user, photoUrl: $photoUrl, likesCount: $likesCount, isLiked: $isLiked, isMine: $isMine, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            (identical(other.isMine, isMine) || other.isMine == isMine) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    rating,
    text,
    user,
    photoUrl,
    likesCount,
    isLiked,
    isMine,
    createdAt,
    updatedAt,
  );

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewImplCopyWith<_$ReviewImpl> get copyWith =>
      __$$ReviewImplCopyWithImpl<_$ReviewImpl>(this, _$identity);
}

abstract class _Review implements Review {
  const factory _Review({
    required final String id,
    required final int rating,
    final String text,
    required final ReviewUser user,
    @JsonKey(name: 'photo_url') final String? photoUrl,
    @JsonKey(name: 'likes_count') final int likesCount,
    @JsonKey(name: 'is_liked') final bool isLiked,
    @JsonKey(name: 'is_mine') final bool isMine,
    @JsonKey(name: 'created_at') final String createdAt,
    @JsonKey(name: 'updated_at') final String updatedAt,
  }) = _$ReviewImpl;

  @override
  String get id;
  @override
  int get rating;
  @override
  String get text;
  @override
  ReviewUser get user;
  @override
  @JsonKey(name: 'photo_url')
  String? get photoUrl;
  @override
  @JsonKey(name: 'likes_count')
  int get likesCount;
  @override
  @JsonKey(name: 'is_liked')
  bool get isLiked;
  @override
  @JsonKey(name: 'is_mine')
  bool get isMine;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;

  /// Create a copy of Review
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewImplCopyWith<_$ReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ReviewsPage {
  int get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<Review> get results => throw _privateConstructorUsedError;

  /// Create a copy of ReviewsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewsPageCopyWith<ReviewsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewsPageCopyWith<$Res> {
  factory $ReviewsPageCopyWith(
    ReviewsPage value,
    $Res Function(ReviewsPage) then,
  ) = _$ReviewsPageCopyWithImpl<$Res, ReviewsPage>;
  @useResult
  $Res call({int count, String? next, String? previous, List<Review> results});
}

/// @nodoc
class _$ReviewsPageCopyWithImpl<$Res, $Val extends ReviewsPage>
    implements $ReviewsPageCopyWith<$Res> {
  _$ReviewsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReviewsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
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
                      as List<Review>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReviewsPageImplCopyWith<$Res>
    implements $ReviewsPageCopyWith<$Res> {
  factory _$$ReviewsPageImplCopyWith(
    _$ReviewsPageImpl value,
    $Res Function(_$ReviewsPageImpl) then,
  ) = __$$ReviewsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count, String? next, String? previous, List<Review> results});
}

/// @nodoc
class __$$ReviewsPageImplCopyWithImpl<$Res>
    extends _$ReviewsPageCopyWithImpl<$Res, _$ReviewsPageImpl>
    implements _$$ReviewsPageImplCopyWith<$Res> {
  __$$ReviewsPageImplCopyWithImpl(
    _$ReviewsPageImpl _value,
    $Res Function(_$ReviewsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReviewsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(
      _$ReviewsPageImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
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
                  as List<Review>,
      ),
    );
  }
}

/// @nodoc

class _$ReviewsPageImpl implements _ReviewsPage {
  const _$ReviewsPageImpl({
    this.count = 0,
    this.next,
    this.previous,
    final List<Review> results = const <Review>[],
  }) : _results = results;

  @override
  @JsonKey()
  final int count;
  @override
  final String? next;
  @override
  final String? previous;
  final List<Review> _results;
  @override
  @JsonKey()
  List<Review> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'ReviewsPage(count: $count, next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewsPageImpl &&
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

  /// Create a copy of ReviewsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewsPageImplCopyWith<_$ReviewsPageImpl> get copyWith =>
      __$$ReviewsPageImplCopyWithImpl<_$ReviewsPageImpl>(this, _$identity);
}

abstract class _ReviewsPage implements ReviewsPage {
  const factory _ReviewsPage({
    final int count,
    final String? next,
    final String? previous,
    final List<Review> results,
  }) = _$ReviewsPageImpl;

  @override
  int get count;
  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<Review> get results;

  /// Create a copy of ReviewsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewsPageImplCopyWith<_$ReviewsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$LikeResponse {
  @JsonKey(name: 'likes_count')
  int get likesCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_liked')
  bool get isLiked => throw _privateConstructorUsedError;
  String? get result => throw _privateConstructorUsedError;

  /// Create a copy of LikeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LikeResponseCopyWith<LikeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LikeResponseCopyWith<$Res> {
  factory $LikeResponseCopyWith(
    LikeResponse value,
    $Res Function(LikeResponse) then,
  ) = _$LikeResponseCopyWithImpl<$Res, LikeResponse>;
  @useResult
  $Res call({
    @JsonKey(name: 'likes_count') int likesCount,
    @JsonKey(name: 'is_liked') bool isLiked,
    String? result,
  });
}

/// @nodoc
class _$LikeResponseCopyWithImpl<$Res, $Val extends LikeResponse>
    implements $LikeResponseCopyWith<$Res> {
  _$LikeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LikeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? likesCount = null,
    Object? isLiked = null,
    Object? result = freezed,
  }) {
    return _then(
      _value.copyWith(
            likesCount: null == likesCount
                ? _value.likesCount
                : likesCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isLiked: null == isLiked
                ? _value.isLiked
                : isLiked // ignore: cast_nullable_to_non_nullable
                      as bool,
            result: freezed == result
                ? _value.result
                : result // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LikeResponseImplCopyWith<$Res>
    implements $LikeResponseCopyWith<$Res> {
  factory _$$LikeResponseImplCopyWith(
    _$LikeResponseImpl value,
    $Res Function(_$LikeResponseImpl) then,
  ) = __$$LikeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'likes_count') int likesCount,
    @JsonKey(name: 'is_liked') bool isLiked,
    String? result,
  });
}

/// @nodoc
class __$$LikeResponseImplCopyWithImpl<$Res>
    extends _$LikeResponseCopyWithImpl<$Res, _$LikeResponseImpl>
    implements _$$LikeResponseImplCopyWith<$Res> {
  __$$LikeResponseImplCopyWithImpl(
    _$LikeResponseImpl _value,
    $Res Function(_$LikeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LikeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? likesCount = null,
    Object? isLiked = null,
    Object? result = freezed,
  }) {
    return _then(
      _$LikeResponseImpl(
        likesCount: null == likesCount
            ? _value.likesCount
            : likesCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isLiked: null == isLiked
            ? _value.isLiked
            : isLiked // ignore: cast_nullable_to_non_nullable
                  as bool,
        result: freezed == result
            ? _value.result
            : result // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$LikeResponseImpl implements _LikeResponse {
  const _$LikeResponseImpl({
    @JsonKey(name: 'likes_count') this.likesCount = 0,
    @JsonKey(name: 'is_liked') this.isLiked = false,
    this.result,
  });

  @override
  @JsonKey(name: 'likes_count')
  final int likesCount;
  @override
  @JsonKey(name: 'is_liked')
  final bool isLiked;
  @override
  final String? result;

  @override
  String toString() {
    return 'LikeResponse(likesCount: $likesCount, isLiked: $isLiked, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LikeResponseImpl &&
            (identical(other.likesCount, likesCount) ||
                other.likesCount == likesCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, likesCount, isLiked, result);

  /// Create a copy of LikeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LikeResponseImplCopyWith<_$LikeResponseImpl> get copyWith =>
      __$$LikeResponseImplCopyWithImpl<_$LikeResponseImpl>(this, _$identity);
}

abstract class _LikeResponse implements LikeResponse {
  const factory _LikeResponse({
    @JsonKey(name: 'likes_count') final int likesCount,
    @JsonKey(name: 'is_liked') final bool isLiked,
    final String? result,
  }) = _$LikeResponseImpl;

  @override
  @JsonKey(name: 'likes_count')
  int get likesCount;
  @override
  @JsonKey(name: 'is_liked')
  bool get isLiked;
  @override
  String? get result;

  /// Create a copy of LikeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LikeResponseImplCopyWith<_$LikeResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
