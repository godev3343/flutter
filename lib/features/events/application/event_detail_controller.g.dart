// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_detail_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$eventDetailControllerHash() =>
    r'3409782b9ee0cfc78a79a62dde910a1a10934f62';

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

abstract class _$EventDetailController
    extends BuildlessAutoDisposeAsyncNotifier<EventDetail> {
  late final String id;

  FutureOr<EventDetail> build(String id);
}

/// See also [EventDetailController].
@ProviderFor(EventDetailController)
const eventDetailControllerProvider = EventDetailControllerFamily();

/// See also [EventDetailController].
class EventDetailControllerFamily extends Family<AsyncValue<EventDetail>> {
  /// See also [EventDetailController].
  const EventDetailControllerFamily();

  /// See also [EventDetailController].
  EventDetailControllerProvider call(String id) {
    return EventDetailControllerProvider(id);
  }

  @override
  EventDetailControllerProvider getProviderOverride(
    covariant EventDetailControllerProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'eventDetailControllerProvider';
}

/// See also [EventDetailController].
class EventDetailControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          EventDetailController,
          EventDetail
        > {
  /// See also [EventDetailController].
  EventDetailControllerProvider(String id)
    : this._internal(
        () => EventDetailController()..id = id,
        from: eventDetailControllerProvider,
        name: r'eventDetailControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$eventDetailControllerHash,
        dependencies: EventDetailControllerFamily._dependencies,
        allTransitiveDependencies:
            EventDetailControllerFamily._allTransitiveDependencies,
        id: id,
      );

  EventDetailControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  FutureOr<EventDetail> runNotifierBuild(
    covariant EventDetailController notifier,
  ) {
    return notifier.build(id);
  }

  @override
  Override overrideWith(EventDetailController Function() create) {
    return ProviderOverride(
      origin: this,
      override: EventDetailControllerProvider._internal(
        () => create()..id = id,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<EventDetailController, EventDetail>
  createElement() {
    return _EventDetailControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EventDetailControllerProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EventDetailControllerRef
    on AutoDisposeAsyncNotifierProviderRef<EventDetail> {
  /// The parameter `id` of this provider.
  String get id;
}

class _EventDetailControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          EventDetailController,
          EventDetail
        >
    with EventDetailControllerRef {
  _EventDetailControllerProviderElement(super.provider);

  @override
  String get id => (origin as EventDetailControllerProvider).id;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
