// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PlaceLocation {
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;

  /// Create a copy of PlaceLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlaceLocationCopyWith<PlaceLocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceLocationCopyWith<$Res> {
  factory $PlaceLocationCopyWith(
    PlaceLocation value,
    $Res Function(PlaceLocation) then,
  ) = _$PlaceLocationCopyWithImpl<$Res, PlaceLocation>;
  @useResult
  $Res call({double lat, double lng});
}

/// @nodoc
class _$PlaceLocationCopyWithImpl<$Res, $Val extends PlaceLocation>
    implements $PlaceLocationCopyWith<$Res> {
  _$PlaceLocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlaceLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null}) {
    return _then(
      _value.copyWith(
            lat: null == lat
                ? _value.lat
                : lat // ignore: cast_nullable_to_non_nullable
                      as double,
            lng: null == lng
                ? _value.lng
                : lng // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlaceLocationImplCopyWith<$Res>
    implements $PlaceLocationCopyWith<$Res> {
  factory _$$PlaceLocationImplCopyWith(
    _$PlaceLocationImpl value,
    $Res Function(_$PlaceLocationImpl) then,
  ) = __$$PlaceLocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double lat, double lng});
}

/// @nodoc
class __$$PlaceLocationImplCopyWithImpl<$Res>
    extends _$PlaceLocationCopyWithImpl<$Res, _$PlaceLocationImpl>
    implements _$$PlaceLocationImplCopyWith<$Res> {
  __$$PlaceLocationImplCopyWithImpl(
    _$PlaceLocationImpl _value,
    $Res Function(_$PlaceLocationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlaceLocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? lat = null, Object? lng = null}) {
    return _then(
      _$PlaceLocationImpl(
        lat: null == lat
            ? _value.lat
            : lat // ignore: cast_nullable_to_non_nullable
                  as double,
        lng: null == lng
            ? _value.lng
            : lng // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$PlaceLocationImpl implements _PlaceLocation {
  const _$PlaceLocationImpl({required this.lat, required this.lng});

  @override
  final double lat;
  @override
  final double lng;

  @override
  String toString() {
    return 'PlaceLocation(lat: $lat, lng: $lng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlaceLocationImpl &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng));
  }

  @override
  int get hashCode => Object.hash(runtimeType, lat, lng);

  /// Create a copy of PlaceLocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceLocationImplCopyWith<_$PlaceLocationImpl> get copyWith =>
      __$$PlaceLocationImplCopyWithImpl<_$PlaceLocationImpl>(this, _$identity);
}

abstract class _PlaceLocation implements PlaceLocation {
  const factory _PlaceLocation({
    required final double lat,
    required final double lng,
  }) = _$PlaceLocationImpl;

  @override
  double get lat;
  @override
  double get lng;

  /// Create a copy of PlaceLocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlaceLocationImplCopyWith<_$PlaceLocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PlaceMarker {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  PlaceLocation get location =>
      throw _privateConstructorUsedError; // у мест без вайбов primary_vibe == null → fallback calm (как в вебе).
  Vibe get primaryVibe => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get thumbUrl => throw _privateConstructorUsedError;

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlaceMarkerCopyWith<PlaceMarker> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceMarkerCopyWith<$Res> {
  factory $PlaceMarkerCopyWith(
    PlaceMarker value,
    $Res Function(PlaceMarker) then,
  ) = _$PlaceMarkerCopyWithImpl<$Res, PlaceMarker>;
  @useResult
  $Res call({
    String id,
    String name,
    PlaceLocation location,
    Vibe primaryVibe,
    String? category,
    String? thumbUrl,
  });

  $PlaceLocationCopyWith<$Res> get location;
}

/// @nodoc
class _$PlaceMarkerCopyWithImpl<$Res, $Val extends PlaceMarker>
    implements $PlaceMarkerCopyWith<$Res> {
  _$PlaceMarkerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? primaryVibe = null,
    Object? category = freezed,
    Object? thumbUrl = freezed,
  }) {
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
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as PlaceLocation,
            primaryVibe: null == primaryVibe
                ? _value.primaryVibe
                : primaryVibe // ignore: cast_nullable_to_non_nullable
                      as Vibe,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            thumbUrl: freezed == thumbUrl
                ? _value.thumbUrl
                : thumbUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlaceLocationCopyWith<$Res> get location {
    return $PlaceLocationCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlaceMarkerImplCopyWith<$Res>
    implements $PlaceMarkerCopyWith<$Res> {
  factory _$$PlaceMarkerImplCopyWith(
    _$PlaceMarkerImpl value,
    $Res Function(_$PlaceMarkerImpl) then,
  ) = __$$PlaceMarkerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    PlaceLocation location,
    Vibe primaryVibe,
    String? category,
    String? thumbUrl,
  });

  @override
  $PlaceLocationCopyWith<$Res> get location;
}

/// @nodoc
class __$$PlaceMarkerImplCopyWithImpl<$Res>
    extends _$PlaceMarkerCopyWithImpl<$Res, _$PlaceMarkerImpl>
    implements _$$PlaceMarkerImplCopyWith<$Res> {
  __$$PlaceMarkerImplCopyWithImpl(
    _$PlaceMarkerImpl _value,
    $Res Function(_$PlaceMarkerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? primaryVibe = null,
    Object? category = freezed,
    Object? thumbUrl = freezed,
  }) {
    return _then(
      _$PlaceMarkerImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as PlaceLocation,
        primaryVibe: null == primaryVibe
            ? _value.primaryVibe
            : primaryVibe // ignore: cast_nullable_to_non_nullable
                  as Vibe,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbUrl: freezed == thumbUrl
            ? _value.thumbUrl
            : thumbUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PlaceMarkerImpl implements _PlaceMarker {
  const _$PlaceMarkerImpl({
    required this.id,
    this.name = '',
    required this.location,
    this.primaryVibe = Vibe.calm,
    this.category,
    this.thumbUrl,
  });

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  final PlaceLocation location;
  // у мест без вайбов primary_vibe == null → fallback calm (как в вебе).
  @override
  @JsonKey()
  final Vibe primaryVibe;
  @override
  final String? category;
  @override
  final String? thumbUrl;

  @override
  String toString() {
    return 'PlaceMarker(id: $id, name: $name, location: $location, primaryVibe: $primaryVibe, category: $category, thumbUrl: $thumbUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlaceMarkerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.primaryVibe, primaryVibe) ||
                other.primaryVibe == primaryVibe) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.thumbUrl, thumbUrl) ||
                other.thumbUrl == thumbUrl));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    location,
    primaryVibe,
    category,
    thumbUrl,
  );

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceMarkerImplCopyWith<_$PlaceMarkerImpl> get copyWith =>
      __$$PlaceMarkerImplCopyWithImpl<_$PlaceMarkerImpl>(this, _$identity);
}

abstract class _PlaceMarker implements PlaceMarker {
  const factory _PlaceMarker({
    required final String id,
    final String name,
    required final PlaceLocation location,
    final Vibe primaryVibe,
    final String? category,
    final String? thumbUrl,
  }) = _$PlaceMarkerImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  PlaceLocation get location; // у мест без вайбов primary_vibe == null → fallback calm (как в вебе).
  @override
  Vibe get primaryVibe;
  @override
  String? get category;
  @override
  String? get thumbUrl;

  /// Create a copy of PlaceMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlaceMarkerImplCopyWith<_$PlaceMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PlaceVibe {
  Vibe get vibe => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;

  /// Create a copy of PlaceVibe
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlaceVibeCopyWith<PlaceVibe> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceVibeCopyWith<$Res> {
  factory $PlaceVibeCopyWith(PlaceVibe value, $Res Function(PlaceVibe) then) =
      _$PlaceVibeCopyWithImpl<$Res, PlaceVibe>;
  @useResult
  $Res call({Vibe vibe, double weight});
}

/// @nodoc
class _$PlaceVibeCopyWithImpl<$Res, $Val extends PlaceVibe>
    implements $PlaceVibeCopyWith<$Res> {
  _$PlaceVibeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlaceVibe
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? vibe = null, Object? weight = null}) {
    return _then(
      _value.copyWith(
            vibe: null == vibe
                ? _value.vibe
                : vibe // ignore: cast_nullable_to_non_nullable
                      as Vibe,
            weight: null == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlaceVibeImplCopyWith<$Res>
    implements $PlaceVibeCopyWith<$Res> {
  factory _$$PlaceVibeImplCopyWith(
    _$PlaceVibeImpl value,
    $Res Function(_$PlaceVibeImpl) then,
  ) = __$$PlaceVibeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Vibe vibe, double weight});
}

/// @nodoc
class __$$PlaceVibeImplCopyWithImpl<$Res>
    extends _$PlaceVibeCopyWithImpl<$Res, _$PlaceVibeImpl>
    implements _$$PlaceVibeImplCopyWith<$Res> {
  __$$PlaceVibeImplCopyWithImpl(
    _$PlaceVibeImpl _value,
    $Res Function(_$PlaceVibeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlaceVibe
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? vibe = null, Object? weight = null}) {
    return _then(
      _$PlaceVibeImpl(
        vibe: null == vibe
            ? _value.vibe
            : vibe // ignore: cast_nullable_to_non_nullable
                  as Vibe,
        weight: null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$PlaceVibeImpl implements _PlaceVibe {
  const _$PlaceVibeImpl({required this.vibe, this.weight = 0});

  @override
  final Vibe vibe;
  @override
  @JsonKey()
  final double weight;

  @override
  String toString() {
    return 'PlaceVibe(vibe: $vibe, weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlaceVibeImpl &&
            (identical(other.vibe, vibe) || other.vibe == vibe) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode => Object.hash(runtimeType, vibe, weight);

  /// Create a copy of PlaceVibe
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceVibeImplCopyWith<_$PlaceVibeImpl> get copyWith =>
      __$$PlaceVibeImplCopyWithImpl<_$PlaceVibeImpl>(this, _$identity);
}

abstract class _PlaceVibe implements PlaceVibe {
  const factory _PlaceVibe({required final Vibe vibe, final double weight}) =
      _$PlaceVibeImpl;

  @override
  Vibe get vibe;
  @override
  double get weight;

  /// Create a copy of PlaceVibe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlaceVibeImplCopyWith<_$PlaceVibeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PlacePhoto {
  String get url => throw _privateConstructorUsedError;
  String? get feedUrl => throw _privateConstructorUsedError;

  /// Create a copy of PlacePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlacePhotoCopyWith<PlacePhoto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlacePhotoCopyWith<$Res> {
  factory $PlacePhotoCopyWith(
    PlacePhoto value,
    $Res Function(PlacePhoto) then,
  ) = _$PlacePhotoCopyWithImpl<$Res, PlacePhoto>;
  @useResult
  $Res call({String url, String? feedUrl});
}

/// @nodoc
class _$PlacePhotoCopyWithImpl<$Res, $Val extends PlacePhoto>
    implements $PlacePhotoCopyWith<$Res> {
  _$PlacePhotoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlacePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null, Object? feedUrl = freezed}) {
    return _then(
      _value.copyWith(
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            feedUrl: freezed == feedUrl
                ? _value.feedUrl
                : feedUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PlacePhotoImplCopyWith<$Res>
    implements $PlacePhotoCopyWith<$Res> {
  factory _$$PlacePhotoImplCopyWith(
    _$PlacePhotoImpl value,
    $Res Function(_$PlacePhotoImpl) then,
  ) = __$$PlacePhotoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String url, String? feedUrl});
}

/// @nodoc
class __$$PlacePhotoImplCopyWithImpl<$Res>
    extends _$PlacePhotoCopyWithImpl<$Res, _$PlacePhotoImpl>
    implements _$$PlacePhotoImplCopyWith<$Res> {
  __$$PlacePhotoImplCopyWithImpl(
    _$PlacePhotoImpl _value,
    $Res Function(_$PlacePhotoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlacePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null, Object? feedUrl = freezed}) {
    return _then(
      _$PlacePhotoImpl(
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        feedUrl: freezed == feedUrl
            ? _value.feedUrl
            : feedUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PlacePhotoImpl implements _PlacePhoto {
  const _$PlacePhotoImpl({required this.url, this.feedUrl});

  @override
  final String url;
  @override
  final String? feedUrl;

  @override
  String toString() {
    return 'PlacePhoto(url: $url, feedUrl: $feedUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlacePhotoImpl &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, url, feedUrl);

  /// Create a copy of PlacePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlacePhotoImplCopyWith<_$PlacePhotoImpl> get copyWith =>
      __$$PlacePhotoImplCopyWithImpl<_$PlacePhotoImpl>(this, _$identity);
}

abstract class _PlacePhoto implements PlacePhoto {
  const factory _PlacePhoto({
    required final String url,
    final String? feedUrl,
  }) = _$PlacePhotoImpl;

  @override
  String get url;
  @override
  String? get feedUrl;

  /// Create a copy of PlacePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlacePhotoImplCopyWith<_$PlacePhotoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PlaceDetail {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  PlaceLocation get location => throw _privateConstructorUsedError;
  Vibe get primaryVibe => throw _privateConstructorUsedError;
  List<PlaceVibe> get vibes => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get hours => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<PlacePhoto> get photos => throw _privateConstructorUsedError;

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlaceDetailCopyWith<PlaceDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceDetailCopyWith<$Res> {
  factory $PlaceDetailCopyWith(
    PlaceDetail value,
    $Res Function(PlaceDetail) then,
  ) = _$PlaceDetailCopyWithImpl<$Res, PlaceDetail>;
  @useResult
  $Res call({
    String id,
    String name,
    PlaceLocation location,
    Vibe primaryVibe,
    List<PlaceVibe> vibes,
    String? category,
    String? address,
    String? hours,
    String? description,
    List<PlacePhoto> photos,
  });

  $PlaceLocationCopyWith<$Res> get location;
}

/// @nodoc
class _$PlaceDetailCopyWithImpl<$Res, $Val extends PlaceDetail>
    implements $PlaceDetailCopyWith<$Res> {
  _$PlaceDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? primaryVibe = null,
    Object? vibes = null,
    Object? category = freezed,
    Object? address = freezed,
    Object? hours = freezed,
    Object? description = freezed,
    Object? photos = null,
  }) {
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
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as PlaceLocation,
            primaryVibe: null == primaryVibe
                ? _value.primaryVibe
                : primaryVibe // ignore: cast_nullable_to_non_nullable
                      as Vibe,
            vibes: null == vibes
                ? _value.vibes
                : vibes // ignore: cast_nullable_to_non_nullable
                      as List<PlaceVibe>,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            hours: freezed == hours
                ? _value.hours
                : hours // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            photos: null == photos
                ? _value.photos
                : photos // ignore: cast_nullable_to_non_nullable
                      as List<PlacePhoto>,
          )
          as $Val,
    );
  }

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlaceLocationCopyWith<$Res> get location {
    return $PlaceLocationCopyWith<$Res>(_value.location, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlaceDetailImplCopyWith<$Res>
    implements $PlaceDetailCopyWith<$Res> {
  factory _$$PlaceDetailImplCopyWith(
    _$PlaceDetailImpl value,
    $Res Function(_$PlaceDetailImpl) then,
  ) = __$$PlaceDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    PlaceLocation location,
    Vibe primaryVibe,
    List<PlaceVibe> vibes,
    String? category,
    String? address,
    String? hours,
    String? description,
    List<PlacePhoto> photos,
  });

  @override
  $PlaceLocationCopyWith<$Res> get location;
}

/// @nodoc
class __$$PlaceDetailImplCopyWithImpl<$Res>
    extends _$PlaceDetailCopyWithImpl<$Res, _$PlaceDetailImpl>
    implements _$$PlaceDetailImplCopyWith<$Res> {
  __$$PlaceDetailImplCopyWithImpl(
    _$PlaceDetailImpl _value,
    $Res Function(_$PlaceDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? location = null,
    Object? primaryVibe = null,
    Object? vibes = null,
    Object? category = freezed,
    Object? address = freezed,
    Object? hours = freezed,
    Object? description = freezed,
    Object? photos = null,
  }) {
    return _then(
      _$PlaceDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as PlaceLocation,
        primaryVibe: null == primaryVibe
            ? _value.primaryVibe
            : primaryVibe // ignore: cast_nullable_to_non_nullable
                  as Vibe,
        vibes: null == vibes
            ? _value._vibes
            : vibes // ignore: cast_nullable_to_non_nullable
                  as List<PlaceVibe>,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        hours: freezed == hours
            ? _value.hours
            : hours // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        photos: null == photos
            ? _value._photos
            : photos // ignore: cast_nullable_to_non_nullable
                  as List<PlacePhoto>,
      ),
    );
  }
}

/// @nodoc

class _$PlaceDetailImpl implements _PlaceDetail {
  const _$PlaceDetailImpl({
    required this.id,
    this.name = '',
    required this.location,
    this.primaryVibe = Vibe.calm,
    final List<PlaceVibe> vibes = const <PlaceVibe>[],
    this.category,
    this.address,
    this.hours,
    this.description,
    final List<PlacePhoto> photos = const <PlacePhoto>[],
  }) : _vibes = vibes,
       _photos = photos;

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  final PlaceLocation location;
  @override
  @JsonKey()
  final Vibe primaryVibe;
  final List<PlaceVibe> _vibes;
  @override
  @JsonKey()
  List<PlaceVibe> get vibes {
    if (_vibes is EqualUnmodifiableListView) return _vibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vibes);
  }

  @override
  final String? category;
  @override
  final String? address;
  @override
  final String? hours;
  @override
  final String? description;
  final List<PlacePhoto> _photos;
  @override
  @JsonKey()
  List<PlacePhoto> get photos {
    if (_photos is EqualUnmodifiableListView) return _photos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photos);
  }

  @override
  String toString() {
    return 'PlaceDetail(id: $id, name: $name, location: $location, primaryVibe: $primaryVibe, vibes: $vibes, category: $category, address: $address, hours: $hours, description: $description, photos: $photos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlaceDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.primaryVibe, primaryVibe) ||
                other.primaryVibe == primaryVibe) &&
            const DeepCollectionEquality().equals(other._vibes, _vibes) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.hours, hours) || other.hours == hours) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._photos, _photos));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    location,
    primaryVibe,
    const DeepCollectionEquality().hash(_vibes),
    category,
    address,
    hours,
    description,
    const DeepCollectionEquality().hash(_photos),
  );

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceDetailImplCopyWith<_$PlaceDetailImpl> get copyWith =>
      __$$PlaceDetailImplCopyWithImpl<_$PlaceDetailImpl>(this, _$identity);
}

abstract class _PlaceDetail implements PlaceDetail {
  const factory _PlaceDetail({
    required final String id,
    final String name,
    required final PlaceLocation location,
    final Vibe primaryVibe,
    final List<PlaceVibe> vibes,
    final String? category,
    final String? address,
    final String? hours,
    final String? description,
    final List<PlacePhoto> photos,
  }) = _$PlaceDetailImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  PlaceLocation get location;
  @override
  Vibe get primaryVibe;
  @override
  List<PlaceVibe> get vibes;
  @override
  String? get category;
  @override
  String? get address;
  @override
  String? get hours;
  @override
  String? get description;
  @override
  List<PlacePhoto> get photos;

  /// Create a copy of PlaceDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlaceDetailImplCopyWith<_$PlaceDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
