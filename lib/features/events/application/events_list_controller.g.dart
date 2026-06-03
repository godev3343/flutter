// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$eventsListControllerHash() =>
    r'ada21d42e4b07cecf22fa63d458ca55ec3c34ec4';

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

abstract class _$EventsListController
    extends BuildlessAutoDisposeAsyncNotifier<EventsListState> {
  late final DateFilterPreset preset;

  FutureOr<EventsListState> build(DateFilterPreset preset);
}

/// See also [EventsListController].
@ProviderFor(EventsListController)
const eventsListControllerProvider = EventsListControllerFamily();

/// See also [EventsListController].
class EventsListControllerFamily extends Family<AsyncValue<EventsListState>> {
  /// See also [EventsListController].
  const EventsListControllerFamily();

  /// See also [EventsListController].
  EventsListControllerProvider call(DateFilterPreset preset) {
    return EventsListControllerProvider(preset);
  }

  @override
  EventsListControllerProvider getProviderOverride(
    covariant EventsListControllerProvider provider,
  ) {
    return call(provider.preset);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'eventsListControllerProvider';
}

/// See also [EventsListController].
class EventsListControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          EventsListController,
          EventsListState
        > {
  /// See also [EventsListController].
  EventsListControllerProvider(DateFilterPreset preset)
    : this._internal(
        () => EventsListController()..preset = preset,
        from: eventsListControllerProvider,
        name: r'eventsListControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$eventsListControllerHash,
        dependencies: EventsListControllerFamily._dependencies,
        allTransitiveDependencies:
            EventsListControllerFamily._allTransitiveDependencies,
        preset: preset,
      );

  EventsListControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.preset,
  }) : super.internal();

  final DateFilterPreset preset;

  @override
  FutureOr<EventsListState> runNotifierBuild(
    covariant EventsListController notifier,
  ) {
    return notifier.build(preset);
  }

  @override
  Override overrideWith(EventsListController Function() create) {
    return ProviderOverride(
      origin: this,
      override: EventsListControllerProvider._internal(
        () => create()..preset = preset,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        preset: preset,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<EventsListController, EventsListState>
  createElement() {
    return _EventsListControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EventsListControllerProvider && other.preset == preset;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, preset.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EventsListControllerRef
    on AutoDisposeAsyncNotifierProviderRef<EventsListState> {
  /// The parameter `preset` of this provider.
  DateFilterPreset get preset;
}

class _EventsListControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          EventsListController,
          EventsListState
        >
    with EventsListControllerRef {
  _EventsListControllerProviderElement(super.provider);

  @override
  DateFilterPreset get preset =>
      (origin as EventsListControllerProvider).preset;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
