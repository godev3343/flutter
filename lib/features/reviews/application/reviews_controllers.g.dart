// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reviews_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$placeReviewsHash() => r'9b37aff79bb81995cb795d5b7601e8b227221210';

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

abstract class _$PlaceReviews
    extends BuildlessAutoDisposeAsyncNotifier<PlaceReviewsState> {
  late final int placeId;

  FutureOr<PlaceReviewsState> build(int placeId);
}

/// See also [PlaceReviews].
@ProviderFor(PlaceReviews)
const placeReviewsProvider = PlaceReviewsFamily();

/// See also [PlaceReviews].
class PlaceReviewsFamily extends Family<AsyncValue<PlaceReviewsState>> {
  /// See also [PlaceReviews].
  const PlaceReviewsFamily();

  /// See also [PlaceReviews].
  PlaceReviewsProvider call(int placeId) {
    return PlaceReviewsProvider(placeId);
  }

  @override
  PlaceReviewsProvider getProviderOverride(
    covariant PlaceReviewsProvider provider,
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
  String? get name => r'placeReviewsProvider';
}

/// See also [PlaceReviews].
class PlaceReviewsProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<PlaceReviews, PlaceReviewsState> {
  /// See also [PlaceReviews].
  PlaceReviewsProvider(int placeId)
    : this._internal(
        () => PlaceReviews()..placeId = placeId,
        from: placeReviewsProvider,
        name: r'placeReviewsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$placeReviewsHash,
        dependencies: PlaceReviewsFamily._dependencies,
        allTransitiveDependencies:
            PlaceReviewsFamily._allTransitiveDependencies,
        placeId: placeId,
      );

  PlaceReviewsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.placeId,
  }) : super.internal();

  final int placeId;

  @override
  FutureOr<PlaceReviewsState> runNotifierBuild(
    covariant PlaceReviews notifier,
  ) {
    return notifier.build(placeId);
  }

  @override
  Override overrideWith(PlaceReviews Function() create) {
    return ProviderOverride(
      origin: this,
      override: PlaceReviewsProvider._internal(
        () => create()..placeId = placeId,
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
  AutoDisposeAsyncNotifierProviderElement<PlaceReviews, PlaceReviewsState>
  createElement() {
    return _PlaceReviewsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PlaceReviewsProvider && other.placeId == placeId;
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
mixin PlaceReviewsRef
    on AutoDisposeAsyncNotifierProviderRef<PlaceReviewsState> {
  /// The parameter `placeId` of this provider.
  int get placeId;
}

class _PlaceReviewsProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<PlaceReviews, PlaceReviewsState>
    with PlaceReviewsRef {
  _PlaceReviewsProviderElement(super.provider);

  @override
  int get placeId => (origin as PlaceReviewsProvider).placeId;
}

String _$reviewsActionsHash() => r'8ea40bb808d15ea28963e6e9c363ee32ad40decc';

abstract class _$ReviewsActions extends BuildlessAutoDisposeNotifier<void> {
  late final int placeId;

  void build(int placeId);
}

/// Мутации над отзывами места + оптимистичный лайк.
/// Порт use-create/update/delete/like-review. placeId — параметр семейства
/// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
///
/// Copied from [ReviewsActions].
@ProviderFor(ReviewsActions)
const reviewsActionsProvider = ReviewsActionsFamily();

/// Мутации над отзывами места + оптимистичный лайк.
/// Порт use-create/update/delete/like-review. placeId — параметр семейства
/// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
///
/// Copied from [ReviewsActions].
class ReviewsActionsFamily extends Family<void> {
  /// Мутации над отзывами места + оптимистичный лайк.
  /// Порт use-create/update/delete/like-review. placeId — параметр семейства
  /// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
  ///
  /// Copied from [ReviewsActions].
  const ReviewsActionsFamily();

  /// Мутации над отзывами места + оптимистичный лайк.
  /// Порт use-create/update/delete/like-review. placeId — параметр семейства
  /// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
  ///
  /// Copied from [ReviewsActions].
  ReviewsActionsProvider call(int placeId) {
    return ReviewsActionsProvider(placeId);
  }

  @override
  ReviewsActionsProvider getProviderOverride(
    covariant ReviewsActionsProvider provider,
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
  String? get name => r'reviewsActionsProvider';
}

/// Мутации над отзывами места + оптимистичный лайк.
/// Порт use-create/update/delete/like-review. placeId — параметр семейства
/// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
///
/// Copied from [ReviewsActions].
class ReviewsActionsProvider
    extends AutoDisposeNotifierProviderImpl<ReviewsActions, void> {
  /// Мутации над отзывами места + оптимистичный лайк.
  /// Порт use-create/update/delete/like-review. placeId — параметр семейства
  /// (как placeId в конструкторе хуков; для лайка он же нужен под инвалидацию).
  ///
  /// Copied from [ReviewsActions].
  ReviewsActionsProvider(int placeId)
    : this._internal(
        () => ReviewsActions()..placeId = placeId,
        from: reviewsActionsProvider,
        name: r'reviewsActionsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$reviewsActionsHash,
        dependencies: ReviewsActionsFamily._dependencies,
        allTransitiveDependencies:
            ReviewsActionsFamily._allTransitiveDependencies,
        placeId: placeId,
      );

  ReviewsActionsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.placeId,
  }) : super.internal();

  final int placeId;

  @override
  void runNotifierBuild(covariant ReviewsActions notifier) {
    return notifier.build(placeId);
  }

  @override
  Override overrideWith(ReviewsActions Function() create) {
    return ProviderOverride(
      origin: this,
      override: ReviewsActionsProvider._internal(
        () => create()..placeId = placeId,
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
  AutoDisposeNotifierProviderElement<ReviewsActions, void> createElement() {
    return _ReviewsActionsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ReviewsActionsProvider && other.placeId == placeId;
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
mixin ReviewsActionsRef on AutoDisposeNotifierProviderRef<void> {
  /// The parameter `placeId` of this provider.
  int get placeId;
}

class _ReviewsActionsProviderElement
    extends AutoDisposeNotifierProviderElement<ReviewsActions, void>
    with ReviewsActionsRef {
  _ReviewsActionsProviderElement(super.provider);

  @override
  int get placeId => (origin as ReviewsActionsProvider).placeId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
