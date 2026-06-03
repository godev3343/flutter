// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$leaderboardHash() => r'a0597cfdcb5ae8178118c2ab4583b88ec5c44fd6';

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

abstract class _$Leaderboard
    extends BuildlessAutoDisposeAsyncNotifier<LeaderboardState> {
  late final bool friends;

  FutureOr<LeaderboardState> build(bool friends);
}

/// See also [Leaderboard].
@ProviderFor(Leaderboard)
const leaderboardProvider = LeaderboardFamily();

/// See also [Leaderboard].
class LeaderboardFamily extends Family<AsyncValue<LeaderboardState>> {
  /// See also [Leaderboard].
  const LeaderboardFamily();

  /// See also [Leaderboard].
  LeaderboardProvider call(bool friends) {
    return LeaderboardProvider(friends);
  }

  @override
  LeaderboardProvider getProviderOverride(
    covariant LeaderboardProvider provider,
  ) {
    return call(provider.friends);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'leaderboardProvider';
}

/// See also [Leaderboard].
class LeaderboardProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<Leaderboard, LeaderboardState> {
  /// See also [Leaderboard].
  LeaderboardProvider(bool friends)
    : this._internal(
        () => Leaderboard()..friends = friends,
        from: leaderboardProvider,
        name: r'leaderboardProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$leaderboardHash,
        dependencies: LeaderboardFamily._dependencies,
        allTransitiveDependencies: LeaderboardFamily._allTransitiveDependencies,
        friends: friends,
      );

  LeaderboardProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.friends,
  }) : super.internal();

  final bool friends;

  @override
  FutureOr<LeaderboardState> runNotifierBuild(covariant Leaderboard notifier) {
    return notifier.build(friends);
  }

  @override
  Override overrideWith(Leaderboard Function() create) {
    return ProviderOverride(
      origin: this,
      override: LeaderboardProvider._internal(
        () => create()..friends = friends,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        friends: friends,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<Leaderboard, LeaderboardState>
  createElement() {
    return _LeaderboardProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LeaderboardProvider && other.friends == friends;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, friends.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LeaderboardRef on AutoDisposeAsyncNotifierProviderRef<LeaderboardState> {
  /// The parameter `friends` of this provider.
  bool get friends;
}

class _LeaderboardProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<Leaderboard, LeaderboardState>
    with LeaderboardRef {
  _LeaderboardProviderElement(super.provider);

  @override
  bool get friends => (origin as LeaderboardProvider).friends;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
