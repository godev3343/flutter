// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userProfileHash() => r'8d701a9e4d14c9472716cbc104f884a80b292273';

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

/// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
/// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
/// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
/// (редирект на /profile).
///
/// Copied from [userProfile].
@ProviderFor(userProfile)
const userProfileProvider = UserProfileFamily();

/// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
/// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
/// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
/// (редирект на /profile).
///
/// Copied from [userProfile].
class UserProfileFamily extends Family<AsyncValue<UserProfile>> {
  /// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
  /// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
  /// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
  /// (редирект на /profile).
  ///
  /// Copied from [userProfile].
  const UserProfileFamily();

  /// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
  /// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
  /// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
  /// (редирект на /profile).
  ///
  /// Copied from [userProfile].
  UserProfileProvider call(int id) {
    return UserProfileProvider(id);
  }

  @override
  UserProfileProvider getProviderOverride(
    covariant UserProfileProvider provider,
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
  String? get name => r'userProfileProvider';
}

/// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
/// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
/// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
/// (редирект на /profile).
///
/// Copied from [userProfile].
class UserProfileProvider extends AutoDisposeFutureProvider<UserProfile> {
  /// Профиль чужого юзера для экрана /users/{id} (порт useUserProfile из
  /// hooks.ts). В вебе refetchOnMount: 'always' и без долгого кеша → autoDispose
  /// (дефолт @riverpod), family по id. UI сам обрабатывает friendshipStatus.self
  /// (редирект на /profile).
  ///
  /// Copied from [userProfile].
  UserProfileProvider(int id)
    : this._internal(
        (ref) => userProfile(ref as UserProfileRef, id),
        from: userProfileProvider,
        name: r'userProfileProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$userProfileHash,
        dependencies: UserProfileFamily._dependencies,
        allTransitiveDependencies: UserProfileFamily._allTransitiveDependencies,
        id: id,
      );

  UserProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final int id;

  @override
  Override overrideWith(
    FutureOr<UserProfile> Function(UserProfileRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UserProfileProvider._internal(
        (ref) => create(ref as UserProfileRef),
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
  AutoDisposeFutureProviderElement<UserProfile> createElement() {
    return _UserProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UserProfileProvider && other.id == id;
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
mixin UserProfileRef on AutoDisposeFutureProviderRef<UserProfile> {
  /// The parameter `id` of this provider.
  int get id;
}

class _UserProfileProviderElement
    extends AutoDisposeFutureProviderElement<UserProfile>
    with UserProfileRef {
  _UserProfileProviderElement(super.provider);

  @override
  int get id => (origin as UserProfileProvider).id;
}

String _$friendshipIdLookupHash() =>
    r'4ef9d251775dd87a1e0c07f73c28a303f197982b';

/// Достаёт friendship_id заявки по userId из загруженных списков incoming/
/// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
/// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
/// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
///
/// Copied from [friendshipIdLookup].
@ProviderFor(friendshipIdLookup)
const friendshipIdLookupProvider = FriendshipIdLookupFamily();

/// Достаёт friendship_id заявки по userId из загруженных списков incoming/
/// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
/// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
/// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
///
/// Copied from [friendshipIdLookup].
class FriendshipIdLookupFamily extends Family<int?> {
  /// Достаёт friendship_id заявки по userId из загруженных списков incoming/
  /// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
  /// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
  /// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
  ///
  /// Copied from [friendshipIdLookup].
  const FriendshipIdLookupFamily();

  /// Достаёт friendship_id заявки по userId из загруженных списков incoming/
  /// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
  /// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
  /// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
  ///
  /// Copied from [friendshipIdLookup].
  FriendshipIdLookupProvider call(int userId) {
    return FriendshipIdLookupProvider(userId);
  }

  @override
  FriendshipIdLookupProvider getProviderOverride(
    covariant FriendshipIdLookupProvider provider,
  ) {
    return call(provider.userId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'friendshipIdLookupProvider';
}

/// Достаёт friendship_id заявки по userId из загруженных списков incoming/
/// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
/// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
/// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
///
/// Copied from [friendshipIdLookup].
class FriendshipIdLookupProvider extends AutoDisposeProvider<int?> {
  /// Достаёт friendship_id заявки по userId из загруженных списков incoming/
  /// outgoing (порт useFriendshipIdLookup): бэк не отдаёт friendship_id в выдаче
  /// поиска, а для «Отменить»/«Принять» он нужен. Подписка на оба списка заодно
  /// прогревает их кеш, как в вебе (SearchUsersPanel держит обе подписки).
  ///
  /// Copied from [friendshipIdLookup].
  FriendshipIdLookupProvider(int userId)
    : this._internal(
        (ref) => friendshipIdLookup(ref as FriendshipIdLookupRef, userId),
        from: friendshipIdLookupProvider,
        name: r'friendshipIdLookupProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$friendshipIdLookupHash,
        dependencies: FriendshipIdLookupFamily._dependencies,
        allTransitiveDependencies:
            FriendshipIdLookupFamily._allTransitiveDependencies,
        userId: userId,
      );

  FriendshipIdLookupProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final int userId;

  @override
  Override overrideWith(int? Function(FriendshipIdLookupRef provider) create) {
    return ProviderOverride(
      origin: this,
      override: FriendshipIdLookupProvider._internal(
        (ref) => create(ref as FriendshipIdLookupRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<int?> createElement() {
    return _FriendshipIdLookupProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FriendshipIdLookupProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FriendshipIdLookupRef on AutoDisposeProviderRef<int?> {
  /// The parameter `userId` of this provider.
  int get userId;
}

class _FriendshipIdLookupProviderElement
    extends AutoDisposeProviderElement<int?>
    with FriendshipIdLookupRef {
  _FriendshipIdLookupProviderElement(super.provider);

  @override
  int get userId => (origin as FriendshipIdLookupProvider).userId;
}

String _$friendsListControllerHash() =>
    r'23c6dae1fbd982fb805594416804ade52cb3ccce';

/// See also [FriendsListController].
@ProviderFor(FriendsListController)
final friendsListControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      FriendsListController,
      FriendsListState
    >.internal(
      FriendsListController.new,
      name: r'friendsListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$friendsListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FriendsListController = AutoDisposeAsyncNotifier<FriendsListState>;
String _$incomingRequestsControllerHash() =>
    r'a65fb2e3f251c745a0a32ac4e8b1b66ae55d413c';

/// See also [IncomingRequestsController].
@ProviderFor(IncomingRequestsController)
final incomingRequestsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      IncomingRequestsController,
      FriendsListState
    >.internal(
      IncomingRequestsController.new,
      name: r'incomingRequestsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$incomingRequestsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$IncomingRequestsController =
    AutoDisposeAsyncNotifier<FriendsListState>;
String _$outgoingRequestsControllerHash() =>
    r'ebce6931cb0c2ab7ce1c0687b0717025c6bf141c';

/// See also [OutgoingRequestsController].
@ProviderFor(OutgoingRequestsController)
final outgoingRequestsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      OutgoingRequestsController,
      FriendsListState
    >.internal(
      OutgoingRequestsController.new,
      name: r'outgoingRequestsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$outgoingRequestsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$OutgoingRequestsController =
    AutoDisposeAsyncNotifier<FriendsListState>;
String _$searchUsersControllerHash() =>
    r'825d1e6e1412ac4b41ca8dddb9da665d0499257e';

abstract class _$SearchUsersController
    extends BuildlessAutoDisposeAsyncNotifier<List<PublicUser>?> {
  late final String query;

  FutureOr<List<PublicUser>?> build(String query);
}

/// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
///
/// Copied from [SearchUsersController].
@ProviderFor(SearchUsersController)
const searchUsersControllerProvider = SearchUsersControllerFamily();

/// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
///
/// Copied from [SearchUsersController].
class SearchUsersControllerFamily
    extends Family<AsyncValue<List<PublicUser>?>> {
  /// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
  ///
  /// Copied from [SearchUsersController].
  const SearchUsersControllerFamily();

  /// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
  ///
  /// Copied from [SearchUsersController].
  SearchUsersControllerProvider call(String query) {
    return SearchUsersControllerProvider(query);
  }

  @override
  SearchUsersControllerProvider getProviderOverride(
    covariant SearchUsersControllerProvider provider,
  ) {
    return call(provider.query);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'searchUsersControllerProvider';
}

/// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
///
/// Copied from [SearchUsersController].
class SearchUsersControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          SearchUsersController,
          List<PublicUser>?
        > {
  /// Поиск пользователей. enabled при query.trim().length >= 2 (иначе пусто).
  ///
  /// Copied from [SearchUsersController].
  SearchUsersControllerProvider(String query)
    : this._internal(
        () => SearchUsersController()..query = query,
        from: searchUsersControllerProvider,
        name: r'searchUsersControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$searchUsersControllerHash,
        dependencies: SearchUsersControllerFamily._dependencies,
        allTransitiveDependencies:
            SearchUsersControllerFamily._allTransitiveDependencies,
        query: query,
      );

  SearchUsersControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.query,
  }) : super.internal();

  final String query;

  @override
  FutureOr<List<PublicUser>?> runNotifierBuild(
    covariant SearchUsersController notifier,
  ) {
    return notifier.build(query);
  }

  @override
  Override overrideWith(SearchUsersController Function() create) {
    return ProviderOverride(
      origin: this,
      override: SearchUsersControllerProvider._internal(
        () => create()..query = query,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        query: query,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<
    SearchUsersController,
    List<PublicUser>?
  >
  createElement() {
    return _SearchUsersControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SearchUsersControllerProvider && other.query == query;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SearchUsersControllerRef
    on AutoDisposeAsyncNotifierProviderRef<List<PublicUser>?> {
  /// The parameter `query` of this provider.
  String get query;
}

class _SearchUsersControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          SearchUsersController,
          List<PublicUser>?
        >
    with SearchUsersControllerRef {
  _SearchUsersControllerProviderElement(super.provider);

  @override
  String get query => (origin as SearchUsersControllerProvider).query;
}

String _$friendsActionsHash() => r'6394fe170b463234999a8000a9051b46d1210d82';

/// Мутации над дружбой. setProfileStatus из веба здесь не нужен (профиль
/// чужого юзера на мобиле пока не открывается), оставляем только инвалидацию
/// списков + поиска и оптимистичное удаление из соответствующего списка.
///
/// Copied from [FriendsActions].
@ProviderFor(FriendsActions)
final friendsActionsProvider =
    AutoDisposeNotifierProvider<FriendsActions, void>.internal(
      FriendsActions.new,
      name: r'friendsActionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$friendsActionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FriendsActions = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
