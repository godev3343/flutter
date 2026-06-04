// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$placeDetailHash() => r'c20926c7dde7f6760661fab5ca7b3170cb38a0fa';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [placeDetail].
@ProviderFor(placeDetail)
const placeDetailProvider = PlaceDetailFamily();

/// See also [placeDetail].
class PlaceDetailFamily extends Family<AsyncValue<PlaceDetail>> {
  /// See also [placeDetail].
  const PlaceDetailFamily();

  /// See also [placeDetail].
  PlaceDetailProvider call(String placeId) {
    return PlaceDetailProvider(placeId);
  }

  @override
  PlaceDetailProvider getProviderOverride(
    covariant PlaceDetailProvider provider,
  ) {
    return call(provider.placeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'placeDetailProvider';
}

/// See also [placeDetail].
class PlaceDetailProvider extends AutoDisposeFutureProvider<PlaceDetail> {
  /// See also [placeDetail].
  PlaceDetailProvider(String placeId)
    : this._internal(
        (ref) => placeDetail(ref as PlaceDetailRef, placeId),
        from: placeDetailProvider,
        name: r'placeDetailProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$placeDetailHash,
        dependencies: PlaceDetailFamily._dependencies,
        allTransitiveDependencies: PlaceDetailFamily._allTransitiveDependencies,
        placeId: placeId,
      );

  PlaceDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.placeId,
  }) : super.internal();

  final String placeId;

  @override
  Override overrideWith(
    FutureOr<PlaceDetail> Function(PlaceDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PlaceDetailProvider._internal(
        (ref) => create(ref as PlaceDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        placeId: placeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PlaceDetail> createElement() {
    return _PlaceDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlaceDetailProvider && other.placeId == placeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, placeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PlaceDetailRef on AutoDisposeFutureProviderRef<PlaceDetail> {
  /// The parameter `placeId` of this provider.
  String get placeId;
}

class _PlaceDetailProviderElement
    extends AutoDisposeFutureProviderElement<PlaceDetail>
    with PlaceDetailRef {
  _PlaceDetailProviderElement(super.provider);

  @override
  String get placeId => (origin as PlaceDetailProvider).placeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
