// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_places_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mapPlacesHash() => r'0e34f455416b6b5bc35ab7af9a233e6de2735ab2';

/// Маркеры в видимой области под текущий фильтр вайбов.
///
/// Copied from [mapPlaces].
@ProviderFor(mapPlaces)
final mapPlacesProvider = AutoDisposeFutureProvider<List<PlaceMarker>>.internal(
  mapPlaces,
  name: r'mapPlacesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mapPlacesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MapPlacesRef = AutoDisposeFutureProviderRef<List<PlaceMarker>>;
String _$mapEventsHash() => r'94dfa76f63aec0dc69ccc8aeebdd37099adf306a';

/// События в видимой области (≈ useEvents(bbox, vibes, enabled=showEvents)).
/// Грузим только когда тумблер включён; иначе пустой список.
///
/// Copied from [mapEvents].
@ProviderFor(mapEvents)
final mapEventsProvider = AutoDisposeFutureProvider<List<EventMarker>>.internal(
  mapEvents,
  name: r'mapEventsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mapEventsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MapEventsRef = AutoDisposeFutureProviderRef<List<EventMarker>>;
String _$mapBboxHash() => r'b17ac75726ea09da216b38743335bf10a1308055';

/// Текущий bbox карты. null до первого camera-idle.
///
/// Copied from [MapBbox].
@ProviderFor(MapBbox)
final mapBboxProvider = AutoDisposeNotifierProvider<MapBbox, Bbox?>.internal(
  MapBbox.new,
  name: r'mapBboxProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mapBboxHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$MapBbox = AutoDisposeNotifier<Bbox?>;
String _$showEventsHash() => r'2024730a8a9d3a19440627d3c2b3faa410b38f5e';

/// Показывать ли события поверх карты (тумблер «События» в фильтре).
///
/// Copied from [ShowEvents].
@ProviderFor(ShowEvents)
final showEventsProvider =
    AutoDisposeNotifierProvider<ShowEvents, bool>.internal(
      ShowEvents.new,
      name: r'showEventsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$showEventsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ShowEvents = AutoDisposeNotifier<bool>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
