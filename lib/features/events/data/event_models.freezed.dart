// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AttendeesCount {
  int get going => throw _privateConstructorUsedError;
  int get interested => throw _privateConstructorUsedError;

  /// Create a copy of AttendeesCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendeesCountCopyWith<AttendeesCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendeesCountCopyWith<$Res> {
  factory $AttendeesCountCopyWith(
    AttendeesCount value,
    $Res Function(AttendeesCount) then,
  ) = _$AttendeesCountCopyWithImpl<$Res, AttendeesCount>;
  @useResult
  $Res call({int going, int interested});
}

/// @nodoc
class _$AttendeesCountCopyWithImpl<$Res, $Val extends AttendeesCount>
    implements $AttendeesCountCopyWith<$Res> {
  _$AttendeesCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendeesCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? going = null, Object? interested = null}) {
    return _then(
      _value.copyWith(
            going: null == going
                ? _value.going
                : going // ignore: cast_nullable_to_non_nullable
                      as int,
            interested: null == interested
                ? _value.interested
                : interested // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendeesCountImplCopyWith<$Res>
    implements $AttendeesCountCopyWith<$Res> {
  factory _$$AttendeesCountImplCopyWith(
    _$AttendeesCountImpl value,
    $Res Function(_$AttendeesCountImpl) then,
  ) = __$$AttendeesCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int going, int interested});
}

/// @nodoc
class __$$AttendeesCountImplCopyWithImpl<$Res>
    extends _$AttendeesCountCopyWithImpl<$Res, _$AttendeesCountImpl>
    implements _$$AttendeesCountImplCopyWith<$Res> {
  __$$AttendeesCountImplCopyWithImpl(
    _$AttendeesCountImpl _value,
    $Res Function(_$AttendeesCountImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendeesCount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? going = null, Object? interested = null}) {
    return _then(
      _$AttendeesCountImpl(
        going: null == going
            ? _value.going
            : going // ignore: cast_nullable_to_non_nullable
                  as int,
        interested: null == interested
            ? _value.interested
            : interested // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$AttendeesCountImpl implements _AttendeesCount {
  const _$AttendeesCountImpl({this.going = 0, this.interested = 0});

  @override
  @JsonKey()
  final int going;
  @override
  @JsonKey()
  final int interested;

  @override
  String toString() {
    return 'AttendeesCount(going: $going, interested: $interested)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendeesCountImpl &&
            (identical(other.going, going) || other.going == going) &&
            (identical(other.interested, interested) ||
                other.interested == interested));
  }

  @override
  int get hashCode => Object.hash(runtimeType, going, interested);

  /// Create a copy of AttendeesCount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendeesCountImplCopyWith<_$AttendeesCountImpl> get copyWith =>
      __$$AttendeesCountImplCopyWithImpl<_$AttendeesCountImpl>(
        this,
        _$identity,
      );
}

abstract class _AttendeesCount implements AttendeesCount {
  const factory _AttendeesCount({final int going, final int interested}) =
      _$AttendeesCountImpl;

  @override
  int get going;
  @override
  int get interested;

  /// Create a copy of AttendeesCount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendeesCountImplCopyWith<_$AttendeesCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EventPlace {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Create a copy of EventPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventPlaceCopyWith<EventPlace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventPlaceCopyWith<$Res> {
  factory $EventPlaceCopyWith(
    EventPlace value,
    $Res Function(EventPlace) then,
  ) = _$EventPlaceCopyWithImpl<$Res, EventPlace>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$EventPlaceCopyWithImpl<$Res, $Val extends EventPlace>
    implements $EventPlaceCopyWith<$Res> {
  _$EventPlaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventPlace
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
abstract class _$$EventPlaceImplCopyWith<$Res>
    implements $EventPlaceCopyWith<$Res> {
  factory _$$EventPlaceImplCopyWith(
    _$EventPlaceImpl value,
    $Res Function(_$EventPlaceImpl) then,
  ) = __$$EventPlaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$EventPlaceImplCopyWithImpl<$Res>
    extends _$EventPlaceCopyWithImpl<$Res, _$EventPlaceImpl>
    implements _$$EventPlaceImplCopyWith<$Res> {
  __$$EventPlaceImplCopyWithImpl(
    _$EventPlaceImpl _value,
    $Res Function(_$EventPlaceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventPlace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$EventPlaceImpl(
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

class _$EventPlaceImpl implements _EventPlace {
  const _$EventPlaceImpl({required this.id, this.name = ''});

  @override
  final String id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'EventPlace(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventPlaceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of EventPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventPlaceImplCopyWith<_$EventPlaceImpl> get copyWith =>
      __$$EventPlaceImplCopyWithImpl<_$EventPlaceImpl>(this, _$identity);
}

abstract class _EventPlace implements EventPlace {
  const factory _EventPlace({required final String id, final String name}) =
      _$EventPlaceImpl;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of EventPlace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventPlaceImplCopyWith<_$EventPlaceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EventOrganizer {
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;

  /// Create a copy of EventOrganizer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventOrganizerCopyWith<EventOrganizer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventOrganizerCopyWith<$Res> {
  factory $EventOrganizerCopyWith(
    EventOrganizer value,
    $Res Function(EventOrganizer) then,
  ) = _$EventOrganizerCopyWithImpl<$Res, EventOrganizer>;
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class _$EventOrganizerCopyWithImpl<$Res, $Val extends EventOrganizer>
    implements $EventOrganizerCopyWith<$Res> {
  _$EventOrganizerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventOrganizer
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
abstract class _$$EventOrganizerImplCopyWith<$Res>
    implements $EventOrganizerCopyWith<$Res> {
  factory _$$EventOrganizerImplCopyWith(
    _$EventOrganizerImpl value,
    $Res Function(_$EventOrganizerImpl) then,
  ) = __$$EventOrganizerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class __$$EventOrganizerImplCopyWithImpl<$Res>
    extends _$EventOrganizerCopyWithImpl<$Res, _$EventOrganizerImpl>
    implements _$$EventOrganizerImplCopyWith<$Res> {
  __$$EventOrganizerImplCopyWithImpl(
    _$EventOrganizerImpl _value,
    $Res Function(_$EventOrganizerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventOrganizer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _$EventOrganizerImpl(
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

class _$EventOrganizerImpl implements _EventOrganizer {
  const _$EventOrganizerImpl({
    this.id = '0',
    this.displayName = 'Без организатора',
    this.avatarUrl,
  });

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final String displayName;
  @override
  final String? avatarUrl;

  @override
  String toString() {
    return 'EventOrganizer(id: $id, displayName: $displayName, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventOrganizerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, displayName, avatarUrl);

  /// Create a copy of EventOrganizer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventOrganizerImplCopyWith<_$EventOrganizerImpl> get copyWith =>
      __$$EventOrganizerImplCopyWithImpl<_$EventOrganizerImpl>(
        this,
        _$identity,
      );
}

abstract class _EventOrganizer implements EventOrganizer {
  const factory _EventOrganizer({
    final String id,
    final String displayName,
    final String? avatarUrl,
  }) = _$EventOrganizerImpl;

  @override
  String get id;
  @override
  String get displayName;
  @override
  String? get avatarUrl;

  /// Create a copy of EventOrganizer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventOrganizerImplCopyWith<_$EventOrganizerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FriendAttendance {
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;

  /// Create a copy of FriendAttendance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FriendAttendanceCopyWith<FriendAttendance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FriendAttendanceCopyWith<$Res> {
  factory $FriendAttendanceCopyWith(
    FriendAttendance value,
    $Res Function(FriendAttendance) then,
  ) = _$FriendAttendanceCopyWithImpl<$Res, FriendAttendance>;
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class _$FriendAttendanceCopyWithImpl<$Res, $Val extends FriendAttendance>
    implements $FriendAttendanceCopyWith<$Res> {
  _$FriendAttendanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FriendAttendance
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
abstract class _$$FriendAttendanceImplCopyWith<$Res>
    implements $FriendAttendanceCopyWith<$Res> {
  factory _$$FriendAttendanceImplCopyWith(
    _$FriendAttendanceImpl value,
    $Res Function(_$FriendAttendanceImpl) then,
  ) = __$$FriendAttendanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String displayName, String? avatarUrl});
}

/// @nodoc
class __$$FriendAttendanceImplCopyWithImpl<$Res>
    extends _$FriendAttendanceCopyWithImpl<$Res, _$FriendAttendanceImpl>
    implements _$$FriendAttendanceImplCopyWith<$Res> {
  __$$FriendAttendanceImplCopyWithImpl(
    _$FriendAttendanceImpl _value,
    $Res Function(_$FriendAttendanceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FriendAttendance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _$FriendAttendanceImpl(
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

class _$FriendAttendanceImpl implements _FriendAttendance {
  const _$FriendAttendanceImpl({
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
    return 'FriendAttendance(id: $id, displayName: $displayName, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FriendAttendanceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, displayName, avatarUrl);

  /// Create a copy of FriendAttendance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FriendAttendanceImplCopyWith<_$FriendAttendanceImpl> get copyWith =>
      __$$FriendAttendanceImplCopyWithImpl<_$FriendAttendanceImpl>(
        this,
        _$identity,
      );
}

abstract class _FriendAttendance implements FriendAttendance {
  const factory _FriendAttendance({
    required final String id,
    final String displayName,
    final String? avatarUrl,
  }) = _$FriendAttendanceImpl;

  @override
  String get id;
  @override
  String get displayName;
  @override
  String? get avatarUrl;

  /// Create a copy of FriendAttendance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FriendAttendanceImplCopyWith<_$FriendAttendanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EventMarker {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get startsAt => throw _privateConstructorUsedError;
  String? get endsAt => throw _privateConstructorUsedError;
  String? get coverUrl => throw _privateConstructorUsedError;
  EventPlace? get place => throw _privateConstructorUsedError;
  List<Vibe> get vibes => throw _privateConstructorUsedError;
  String? get price => throw _privateConstructorUsedError;
  AttendeesCount get attendeesCount =>
      throw _privateConstructorUsedError; // Координаты для маркера на карте (бэк отдаёт `location` в списке).
  double? get lat => throw _privateConstructorUsedError;
  double? get lng => throw _privateConstructorUsedError;

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventMarkerCopyWith<EventMarker> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventMarkerCopyWith<$Res> {
  factory $EventMarkerCopyWith(
    EventMarker value,
    $Res Function(EventMarker) then,
  ) = _$EventMarkerCopyWithImpl<$Res, EventMarker>;
  @useResult
  $Res call({
    String id,
    String title,
    String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    List<Vibe> vibes,
    String? price,
    AttendeesCount attendeesCount,
    double? lat,
    double? lng,
  });

  $EventPlaceCopyWith<$Res>? get place;
  $AttendeesCountCopyWith<$Res> get attendeesCount;
}

/// @nodoc
class _$EventMarkerCopyWithImpl<$Res, $Val extends EventMarker>
    implements $EventMarkerCopyWith<$Res> {
  _$EventMarkerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startsAt = null,
    Object? endsAt = freezed,
    Object? coverUrl = freezed,
    Object? place = freezed,
    Object? vibes = null,
    Object? price = freezed,
    Object? attendeesCount = null,
    Object? lat = freezed,
    Object? lng = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            startsAt: null == startsAt
                ? _value.startsAt
                : startsAt // ignore: cast_nullable_to_non_nullable
                      as String,
            endsAt: freezed == endsAt
                ? _value.endsAt
                : endsAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            coverUrl: freezed == coverUrl
                ? _value.coverUrl
                : coverUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            place: freezed == place
                ? _value.place
                : place // ignore: cast_nullable_to_non_nullable
                      as EventPlace?,
            vibes: null == vibes
                ? _value.vibes
                : vibes // ignore: cast_nullable_to_non_nullable
                      as List<Vibe>,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as String?,
            attendeesCount: null == attendeesCount
                ? _value.attendeesCount
                : attendeesCount // ignore: cast_nullable_to_non_nullable
                      as AttendeesCount,
            lat: freezed == lat
                ? _value.lat
                : lat // ignore: cast_nullable_to_non_nullable
                      as double?,
            lng: freezed == lng
                ? _value.lng
                : lng // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventPlaceCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $EventPlaceCopyWith<$Res>(_value.place!, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AttendeesCountCopyWith<$Res> get attendeesCount {
    return $AttendeesCountCopyWith<$Res>(_value.attendeesCount, (value) {
      return _then(_value.copyWith(attendeesCount: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventMarkerImplCopyWith<$Res>
    implements $EventMarkerCopyWith<$Res> {
  factory _$$EventMarkerImplCopyWith(
    _$EventMarkerImpl value,
    $Res Function(_$EventMarkerImpl) then,
  ) = __$$EventMarkerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    List<Vibe> vibes,
    String? price,
    AttendeesCount attendeesCount,
    double? lat,
    double? lng,
  });

  @override
  $EventPlaceCopyWith<$Res>? get place;
  @override
  $AttendeesCountCopyWith<$Res> get attendeesCount;
}

/// @nodoc
class __$$EventMarkerImplCopyWithImpl<$Res>
    extends _$EventMarkerCopyWithImpl<$Res, _$EventMarkerImpl>
    implements _$$EventMarkerImplCopyWith<$Res> {
  __$$EventMarkerImplCopyWithImpl(
    _$EventMarkerImpl _value,
    $Res Function(_$EventMarkerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startsAt = null,
    Object? endsAt = freezed,
    Object? coverUrl = freezed,
    Object? place = freezed,
    Object? vibes = null,
    Object? price = freezed,
    Object? attendeesCount = null,
    Object? lat = freezed,
    Object? lng = freezed,
  }) {
    return _then(
      _$EventMarkerImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        startsAt: null == startsAt
            ? _value.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as String,
        endsAt: freezed == endsAt
            ? _value.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverUrl: freezed == coverUrl
            ? _value.coverUrl
            : coverUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _value.place
            : place // ignore: cast_nullable_to_non_nullable
                  as EventPlace?,
        vibes: null == vibes
            ? _value._vibes
            : vibes // ignore: cast_nullable_to_non_nullable
                  as List<Vibe>,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as String?,
        attendeesCount: null == attendeesCount
            ? _value.attendeesCount
            : attendeesCount // ignore: cast_nullable_to_non_nullable
                  as AttendeesCount,
        lat: freezed == lat
            ? _value.lat
            : lat // ignore: cast_nullable_to_non_nullable
                  as double?,
        lng: freezed == lng
            ? _value.lng
            : lng // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc

class _$EventMarkerImpl extends _EventMarker {
  const _$EventMarkerImpl({
    required this.id,
    this.title = '',
    this.startsAt = '',
    this.endsAt,
    this.coverUrl,
    this.place,
    final List<Vibe> vibes = const <Vibe>[],
    this.price,
    this.attendeesCount = const AttendeesCount(),
    this.lat,
    this.lng,
  }) : _vibes = vibes,
       super._();

  @override
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String startsAt;
  @override
  final String? endsAt;
  @override
  final String? coverUrl;
  @override
  final EventPlace? place;
  final List<Vibe> _vibes;
  @override
  @JsonKey()
  List<Vibe> get vibes {
    if (_vibes is EqualUnmodifiableListView) return _vibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vibes);
  }

  @override
  final String? price;
  @override
  @JsonKey()
  final AttendeesCount attendeesCount;
  // Координаты для маркера на карте (бэк отдаёт `location` в списке).
  @override
  final double? lat;
  @override
  final double? lng;

  @override
  String toString() {
    return 'EventMarker(id: $id, title: $title, startsAt: $startsAt, endsAt: $endsAt, coverUrl: $coverUrl, place: $place, vibes: $vibes, price: $price, attendeesCount: $attendeesCount, lat: $lat, lng: $lng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventMarkerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.coverUrl, coverUrl) ||
                other.coverUrl == coverUrl) &&
            (identical(other.place, place) || other.place == place) &&
            const DeepCollectionEquality().equals(other._vibes, _vibes) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.attendeesCount, attendeesCount) ||
                other.attendeesCount == attendeesCount) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    startsAt,
    endsAt,
    coverUrl,
    place,
    const DeepCollectionEquality().hash(_vibes),
    price,
    attendeesCount,
    lat,
    lng,
  );

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventMarkerImplCopyWith<_$EventMarkerImpl> get copyWith =>
      __$$EventMarkerImplCopyWithImpl<_$EventMarkerImpl>(this, _$identity);
}

abstract class _EventMarker extends EventMarker {
  const factory _EventMarker({
    required final String id,
    final String title,
    final String startsAt,
    final String? endsAt,
    final String? coverUrl,
    final EventPlace? place,
    final List<Vibe> vibes,
    final String? price,
    final AttendeesCount attendeesCount,
    final double? lat,
    final double? lng,
  }) = _$EventMarkerImpl;
  const _EventMarker._() : super._();

  @override
  String get id;
  @override
  String get title;
  @override
  String get startsAt;
  @override
  String? get endsAt;
  @override
  String? get coverUrl;
  @override
  EventPlace? get place;
  @override
  List<Vibe> get vibes;
  @override
  String? get price;
  @override
  AttendeesCount get attendeesCount; // Координаты для маркера на карте (бэк отдаёт `location` в списке).
  @override
  double? get lat;
  @override
  double? get lng;

  /// Create a copy of EventMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventMarkerImplCopyWith<_$EventMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EventDetail {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get startsAt => throw _privateConstructorUsedError;
  String? get endsAt => throw _privateConstructorUsedError;
  String? get coverUrl => throw _privateConstructorUsedError;
  EventPlace? get place => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<Vibe> get vibes => throw _privateConstructorUsedError;
  String? get price => throw _privateConstructorUsedError;
  AttendeesCount get attendeesCount => throw _privateConstructorUsedError;
  EventOrganizer get organizer => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  bool get isGoing => throw _privateConstructorUsedError;
  List<FriendAttendance> get friendsAttending =>
      throw _privateConstructorUsedError;

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventDetailCopyWith<EventDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventDetailCopyWith<$Res> {
  factory $EventDetailCopyWith(
    EventDetail value,
    $Res Function(EventDetail) then,
  ) = _$EventDetailCopyWithImpl<$Res, EventDetail>;
  @useResult
  $Res call({
    String id,
    String title,
    String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    String? description,
    List<Vibe> vibes,
    String? price,
    AttendeesCount attendeesCount,
    EventOrganizer organizer,
    String? url,
    bool isGoing,
    List<FriendAttendance> friendsAttending,
  });

  $EventPlaceCopyWith<$Res>? get place;
  $AttendeesCountCopyWith<$Res> get attendeesCount;
  $EventOrganizerCopyWith<$Res> get organizer;
}

/// @nodoc
class _$EventDetailCopyWithImpl<$Res, $Val extends EventDetail>
    implements $EventDetailCopyWith<$Res> {
  _$EventDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startsAt = null,
    Object? endsAt = freezed,
    Object? coverUrl = freezed,
    Object? place = freezed,
    Object? description = freezed,
    Object? vibes = null,
    Object? price = freezed,
    Object? attendeesCount = null,
    Object? organizer = null,
    Object? url = freezed,
    Object? isGoing = null,
    Object? friendsAttending = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            startsAt: null == startsAt
                ? _value.startsAt
                : startsAt // ignore: cast_nullable_to_non_nullable
                      as String,
            endsAt: freezed == endsAt
                ? _value.endsAt
                : endsAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            coverUrl: freezed == coverUrl
                ? _value.coverUrl
                : coverUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            place: freezed == place
                ? _value.place
                : place // ignore: cast_nullable_to_non_nullable
                      as EventPlace?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            vibes: null == vibes
                ? _value.vibes
                : vibes // ignore: cast_nullable_to_non_nullable
                      as List<Vibe>,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as String?,
            attendeesCount: null == attendeesCount
                ? _value.attendeesCount
                : attendeesCount // ignore: cast_nullable_to_non_nullable
                      as AttendeesCount,
            organizer: null == organizer
                ? _value.organizer
                : organizer // ignore: cast_nullable_to_non_nullable
                      as EventOrganizer,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            isGoing: null == isGoing
                ? _value.isGoing
                : isGoing // ignore: cast_nullable_to_non_nullable
                      as bool,
            friendsAttending: null == friendsAttending
                ? _value.friendsAttending
                : friendsAttending // ignore: cast_nullable_to_non_nullable
                      as List<FriendAttendance>,
          )
          as $Val,
    );
  }

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventPlaceCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $EventPlaceCopyWith<$Res>(_value.place!, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AttendeesCountCopyWith<$Res> get attendeesCount {
    return $AttendeesCountCopyWith<$Res>(_value.attendeesCount, (value) {
      return _then(_value.copyWith(attendeesCount: value) as $Val);
    });
  }

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventOrganizerCopyWith<$Res> get organizer {
    return $EventOrganizerCopyWith<$Res>(_value.organizer, (value) {
      return _then(_value.copyWith(organizer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventDetailImplCopyWith<$Res>
    implements $EventDetailCopyWith<$Res> {
  factory _$$EventDetailImplCopyWith(
    _$EventDetailImpl value,
    $Res Function(_$EventDetailImpl) then,
  ) = __$$EventDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String startsAt,
    String? endsAt,
    String? coverUrl,
    EventPlace? place,
    String? description,
    List<Vibe> vibes,
    String? price,
    AttendeesCount attendeesCount,
    EventOrganizer organizer,
    String? url,
    bool isGoing,
    List<FriendAttendance> friendsAttending,
  });

  @override
  $EventPlaceCopyWith<$Res>? get place;
  @override
  $AttendeesCountCopyWith<$Res> get attendeesCount;
  @override
  $EventOrganizerCopyWith<$Res> get organizer;
}

/// @nodoc
class __$$EventDetailImplCopyWithImpl<$Res>
    extends _$EventDetailCopyWithImpl<$Res, _$EventDetailImpl>
    implements _$$EventDetailImplCopyWith<$Res> {
  __$$EventDetailImplCopyWithImpl(
    _$EventDetailImpl _value,
    $Res Function(_$EventDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? startsAt = null,
    Object? endsAt = freezed,
    Object? coverUrl = freezed,
    Object? place = freezed,
    Object? description = freezed,
    Object? vibes = null,
    Object? price = freezed,
    Object? attendeesCount = null,
    Object? organizer = null,
    Object? url = freezed,
    Object? isGoing = null,
    Object? friendsAttending = null,
  }) {
    return _then(
      _$EventDetailImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        startsAt: null == startsAt
            ? _value.startsAt
            : startsAt // ignore: cast_nullable_to_non_nullable
                  as String,
        endsAt: freezed == endsAt
            ? _value.endsAt
            : endsAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        coverUrl: freezed == coverUrl
            ? _value.coverUrl
            : coverUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        place: freezed == place
            ? _value.place
            : place // ignore: cast_nullable_to_non_nullable
                  as EventPlace?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        vibes: null == vibes
            ? _value._vibes
            : vibes // ignore: cast_nullable_to_non_nullable
                  as List<Vibe>,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as String?,
        attendeesCount: null == attendeesCount
            ? _value.attendeesCount
            : attendeesCount // ignore: cast_nullable_to_non_nullable
                  as AttendeesCount,
        organizer: null == organizer
            ? _value.organizer
            : organizer // ignore: cast_nullable_to_non_nullable
                  as EventOrganizer,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        isGoing: null == isGoing
            ? _value.isGoing
            : isGoing // ignore: cast_nullable_to_non_nullable
                  as bool,
        friendsAttending: null == friendsAttending
            ? _value._friendsAttending
            : friendsAttending // ignore: cast_nullable_to_non_nullable
                  as List<FriendAttendance>,
      ),
    );
  }
}

/// @nodoc

class _$EventDetailImpl implements _EventDetail {
  const _$EventDetailImpl({
    required this.id,
    this.title = '',
    this.startsAt = '',
    this.endsAt,
    this.coverUrl,
    this.place,
    this.description,
    final List<Vibe> vibes = const <Vibe>[],
    this.price,
    this.attendeesCount = const AttendeesCount(),
    this.organizer = const EventOrganizer(),
    this.url,
    this.isGoing = false,
    final List<FriendAttendance> friendsAttending = const <FriendAttendance>[],
  }) : _vibes = vibes,
       _friendsAttending = friendsAttending;

  @override
  final String id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String startsAt;
  @override
  final String? endsAt;
  @override
  final String? coverUrl;
  @override
  final EventPlace? place;
  @override
  final String? description;
  final List<Vibe> _vibes;
  @override
  @JsonKey()
  List<Vibe> get vibes {
    if (_vibes is EqualUnmodifiableListView) return _vibes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vibes);
  }

  @override
  final String? price;
  @override
  @JsonKey()
  final AttendeesCount attendeesCount;
  @override
  @JsonKey()
  final EventOrganizer organizer;
  @override
  final String? url;
  @override
  @JsonKey()
  final bool isGoing;
  final List<FriendAttendance> _friendsAttending;
  @override
  @JsonKey()
  List<FriendAttendance> get friendsAttending {
    if (_friendsAttending is EqualUnmodifiableListView)
      return _friendsAttending;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_friendsAttending);
  }

  @override
  String toString() {
    return 'EventDetail(id: $id, title: $title, startsAt: $startsAt, endsAt: $endsAt, coverUrl: $coverUrl, place: $place, description: $description, vibes: $vibes, price: $price, attendeesCount: $attendeesCount, organizer: $organizer, url: $url, isGoing: $isGoing, friendsAttending: $friendsAttending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventDetailImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.coverUrl, coverUrl) ||
                other.coverUrl == coverUrl) &&
            (identical(other.place, place) || other.place == place) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._vibes, _vibes) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.attendeesCount, attendeesCount) ||
                other.attendeesCount == attendeesCount) &&
            (identical(other.organizer, organizer) ||
                other.organizer == organizer) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.isGoing, isGoing) || other.isGoing == isGoing) &&
            const DeepCollectionEquality().equals(
              other._friendsAttending,
              _friendsAttending,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    startsAt,
    endsAt,
    coverUrl,
    place,
    description,
    const DeepCollectionEquality().hash(_vibes),
    price,
    attendeesCount,
    organizer,
    url,
    isGoing,
    const DeepCollectionEquality().hash(_friendsAttending),
  );

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventDetailImplCopyWith<_$EventDetailImpl> get copyWith =>
      __$$EventDetailImplCopyWithImpl<_$EventDetailImpl>(this, _$identity);
}

abstract class _EventDetail implements EventDetail {
  const factory _EventDetail({
    required final String id,
    final String title,
    final String startsAt,
    final String? endsAt,
    final String? coverUrl,
    final EventPlace? place,
    final String? description,
    final List<Vibe> vibes,
    final String? price,
    final AttendeesCount attendeesCount,
    final EventOrganizer organizer,
    final String? url,
    final bool isGoing,
    final List<FriendAttendance> friendsAttending,
  }) = _$EventDetailImpl;

  @override
  String get id;
  @override
  String get title;
  @override
  String get startsAt;
  @override
  String? get endsAt;
  @override
  String? get coverUrl;
  @override
  EventPlace? get place;
  @override
  String? get description;
  @override
  List<Vibe> get vibes;
  @override
  String? get price;
  @override
  AttendeesCount get attendeesCount;
  @override
  EventOrganizer get organizer;
  @override
  String? get url;
  @override
  bool get isGoing;
  @override
  List<FriendAttendance> get friendsAttending;

  /// Create a copy of EventDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventDetailImplCopyWith<_$EventDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AttendanceState {
  bool get isGoing => throw _privateConstructorUsedError;
  int get attendeesCount => throw _privateConstructorUsedError;
  List<FriendAttendance> get friendsAttending =>
      throw _privateConstructorUsedError;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceStateCopyWith<AttendanceState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceStateCopyWith<$Res> {
  factory $AttendanceStateCopyWith(
    AttendanceState value,
    $Res Function(AttendanceState) then,
  ) = _$AttendanceStateCopyWithImpl<$Res, AttendanceState>;
  @useResult
  $Res call({
    bool isGoing,
    int attendeesCount,
    List<FriendAttendance> friendsAttending,
  });
}

/// @nodoc
class _$AttendanceStateCopyWithImpl<$Res, $Val extends AttendanceState>
    implements $AttendanceStateCopyWith<$Res> {
  _$AttendanceStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoing = null,
    Object? attendeesCount = null,
    Object? friendsAttending = null,
  }) {
    return _then(
      _value.copyWith(
            isGoing: null == isGoing
                ? _value.isGoing
                : isGoing // ignore: cast_nullable_to_non_nullable
                      as bool,
            attendeesCount: null == attendeesCount
                ? _value.attendeesCount
                : attendeesCount // ignore: cast_nullable_to_non_nullable
                      as int,
            friendsAttending: null == friendsAttending
                ? _value.friendsAttending
                : friendsAttending // ignore: cast_nullable_to_non_nullable
                      as List<FriendAttendance>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttendanceStateImplCopyWith<$Res>
    implements $AttendanceStateCopyWith<$Res> {
  factory _$$AttendanceStateImplCopyWith(
    _$AttendanceStateImpl value,
    $Res Function(_$AttendanceStateImpl) then,
  ) = __$$AttendanceStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isGoing,
    int attendeesCount,
    List<FriendAttendance> friendsAttending,
  });
}

/// @nodoc
class __$$AttendanceStateImplCopyWithImpl<$Res>
    extends _$AttendanceStateCopyWithImpl<$Res, _$AttendanceStateImpl>
    implements _$$AttendanceStateImplCopyWith<$Res> {
  __$$AttendanceStateImplCopyWithImpl(
    _$AttendanceStateImpl _value,
    $Res Function(_$AttendanceStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isGoing = null,
    Object? attendeesCount = null,
    Object? friendsAttending = null,
  }) {
    return _then(
      _$AttendanceStateImpl(
        isGoing: null == isGoing
            ? _value.isGoing
            : isGoing // ignore: cast_nullable_to_non_nullable
                  as bool,
        attendeesCount: null == attendeesCount
            ? _value.attendeesCount
            : attendeesCount // ignore: cast_nullable_to_non_nullable
                  as int,
        friendsAttending: null == friendsAttending
            ? _value._friendsAttending
            : friendsAttending // ignore: cast_nullable_to_non_nullable
                  as List<FriendAttendance>,
      ),
    );
  }
}

/// @nodoc

class _$AttendanceStateImpl implements _AttendanceState {
  const _$AttendanceStateImpl({
    this.isGoing = false,
    this.attendeesCount = 0,
    final List<FriendAttendance> friendsAttending = const <FriendAttendance>[],
  }) : _friendsAttending = friendsAttending;

  @override
  @JsonKey()
  final bool isGoing;
  @override
  @JsonKey()
  final int attendeesCount;
  final List<FriendAttendance> _friendsAttending;
  @override
  @JsonKey()
  List<FriendAttendance> get friendsAttending {
    if (_friendsAttending is EqualUnmodifiableListView)
      return _friendsAttending;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_friendsAttending);
  }

  @override
  String toString() {
    return 'AttendanceState(isGoing: $isGoing, attendeesCount: $attendeesCount, friendsAttending: $friendsAttending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceStateImpl &&
            (identical(other.isGoing, isGoing) || other.isGoing == isGoing) &&
            (identical(other.attendeesCount, attendeesCount) ||
                other.attendeesCount == attendeesCount) &&
            const DeepCollectionEquality().equals(
              other._friendsAttending,
              _friendsAttending,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isGoing,
    attendeesCount,
    const DeepCollectionEquality().hash(_friendsAttending),
  );

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceStateImplCopyWith<_$AttendanceStateImpl> get copyWith =>
      __$$AttendanceStateImplCopyWithImpl<_$AttendanceStateImpl>(
        this,
        _$identity,
      );
}

abstract class _AttendanceState implements AttendanceState {
  const factory _AttendanceState({
    final bool isGoing,
    final int attendeesCount,
    final List<FriendAttendance> friendsAttending,
  }) = _$AttendanceStateImpl;

  @override
  bool get isGoing;
  @override
  int get attendeesCount;
  @override
  List<FriendAttendance> get friendsAttending;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceStateImplCopyWith<_$AttendanceStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$EventsPage {
  int? get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<EventMarker> get results => throw _privateConstructorUsedError;

  /// Create a copy of EventsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventsPageCopyWith<EventsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventsPageCopyWith<$Res> {
  factory $EventsPageCopyWith(
    EventsPage value,
    $Res Function(EventsPage) then,
  ) = _$EventsPageCopyWithImpl<$Res, EventsPage>;
  @useResult
  $Res call({
    int? count,
    String? next,
    String? previous,
    List<EventMarker> results,
  });
}

/// @nodoc
class _$EventsPageCopyWithImpl<$Res, $Val extends EventsPage>
    implements $EventsPageCopyWith<$Res> {
  _$EventsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventsPage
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
                      as List<EventMarker>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EventsPageImplCopyWith<$Res>
    implements $EventsPageCopyWith<$Res> {
  factory _$$EventsPageImplCopyWith(
    _$EventsPageImpl value,
    $Res Function(_$EventsPageImpl) then,
  ) = __$$EventsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? count,
    String? next,
    String? previous,
    List<EventMarker> results,
  });
}

/// @nodoc
class __$$EventsPageImplCopyWithImpl<$Res>
    extends _$EventsPageCopyWithImpl<$Res, _$EventsPageImpl>
    implements _$$EventsPageImplCopyWith<$Res> {
  __$$EventsPageImplCopyWithImpl(
    _$EventsPageImpl _value,
    $Res Function(_$EventsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventsPage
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
      _$EventsPageImpl(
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
                  as List<EventMarker>,
      ),
    );
  }
}

/// @nodoc

class _$EventsPageImpl implements _EventsPage {
  const _$EventsPageImpl({
    this.count,
    this.next,
    this.previous,
    final List<EventMarker> results = const <EventMarker>[],
  }) : _results = results;

  @override
  final int? count;
  @override
  final String? next;
  @override
  final String? previous;
  final List<EventMarker> _results;
  @override
  @JsonKey()
  List<EventMarker> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'EventsPage(count: $count, next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventsPageImpl &&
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

  /// Create a copy of EventsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventsPageImplCopyWith<_$EventsPageImpl> get copyWith =>
      __$$EventsPageImplCopyWithImpl<_$EventsPageImpl>(this, _$identity);
}

abstract class _EventsPage implements EventsPage {
  const factory _EventsPage({
    final int? count,
    final String? next,
    final String? previous,
    final List<EventMarker> results,
  }) = _$EventsPageImpl;

  @override
  int? get count;
  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<EventMarker> get results;

  /// Create a copy of EventsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventsPageImplCopyWith<_$EventsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
