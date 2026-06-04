// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentUserIdHash() => r'bf750232e72b479478a2047f0d0d21150fb2c1f5';

/// id залогиненного юзера (0, если сессии нет). Используется в UI и при
/// создании оптимистичных сообщений.
///
/// Copied from [currentUserId].
@ProviderFor(currentUserId)
final currentUserIdProvider = AutoDisposeProvider<int>.internal(
  currentUserId,
  name: r'currentUserIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentUserIdRef = AutoDisposeProviderRef<int>;
String _$conversationsControllerHash() =>
    r'dc6ccb366d510b003ab53ea29500c6bfa7b84bf0';

/// Список переписок. Слушает поток: входящее сообщение поднимает чат наверх и
/// увеличивает unread, смена статуса обновляет превью последнего сообщения.
///
/// Copied from [ConversationsController].
@ProviderFor(ConversationsController)
final conversationsControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      ConversationsController,
      List<Conversation>
    >.internal(
      ConversationsController.new,
      name: r'conversationsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$conversationsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ConversationsController =
    AutoDisposeAsyncNotifier<List<Conversation>>;
String _$chatThreadControllerHash() =>
    r'ac77dc9eb922ef75c92aee957bfcc62a83b71bcf';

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

abstract class _$ChatThreadController
    extends BuildlessAutoDisposeAsyncNotifier<ChatThreadState> {
  late final String conversationId;

  FutureOr<ChatThreadState> build(String conversationId);
}

/// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
/// по этой переписке; вход на экран помечает её прочитанной.
///
/// Copied from [ChatThreadController].
@ProviderFor(ChatThreadController)
const chatThreadControllerProvider = ChatThreadControllerFamily();

/// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
/// по этой переписке; вход на экран помечает её прочитанной.
///
/// Copied from [ChatThreadController].
class ChatThreadControllerFamily extends Family<AsyncValue<ChatThreadState>> {
  /// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
  /// по этой переписке; вход на экран помечает её прочитанной.
  ///
  /// Copied from [ChatThreadController].
  const ChatThreadControllerFamily();

  /// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
  /// по этой переписке; вход на экран помечает её прочитанной.
  ///
  /// Copied from [ChatThreadController].
  ChatThreadControllerProvider call(String conversationId) {
    return ChatThreadControllerProvider(conversationId);
  }

  @override
  ChatThreadControllerProvider getProviderOverride(
    covariant ChatThreadControllerProvider provider,
  ) {
    return call(provider.conversationId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'chatThreadControllerProvider';
}

/// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
/// по этой переписке; вход на экран помечает её прочитанной.
///
/// Copied from [ChatThreadController].
class ChatThreadControllerProvider
    extends
        AutoDisposeAsyncNotifierProviderImpl<
          ChatThreadController,
          ChatThreadState
        > {
  /// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
  /// по этой переписке; вход на экран помечает её прочитанной.
  ///
  /// Copied from [ChatThreadController].
  ChatThreadControllerProvider(String conversationId)
    : this._internal(
        () => ChatThreadController()..conversationId = conversationId,
        from: chatThreadControllerProvider,
        name: r'chatThreadControllerProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$chatThreadControllerHash,
        dependencies: ChatThreadControllerFamily._dependencies,
        allTransitiveDependencies:
            ChatThreadControllerFamily._allTransitiveDependencies,
        conversationId: conversationId,
      );

  ChatThreadControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.conversationId,
  }) : super.internal();

  final String conversationId;

  @override
  FutureOr<ChatThreadState> runNotifierBuild(
    covariant ChatThreadController notifier,
  ) {
    return notifier.build(conversationId);
  }

  @override
  Override overrideWith(ChatThreadController Function() create) {
    return ProviderOverride(
      origin: this,
      override: ChatThreadControllerProvider._internal(
        () => create()..conversationId = conversationId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        conversationId: conversationId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ChatThreadController, ChatThreadState>
  createElement() {
    return _ChatThreadControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatThreadControllerProvider &&
        other.conversationId == conversationId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, conversationId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ChatThreadControllerRef
    on AutoDisposeAsyncNotifierProviderRef<ChatThreadState> {
  /// The parameter `conversationId` of this provider.
  String get conversationId;
}

class _ChatThreadControllerProviderElement
    extends
        AutoDisposeAsyncNotifierProviderElement<
          ChatThreadController,
          ChatThreadState
        >
    with ChatThreadControllerRef {
  _ChatThreadControllerProviderElement(super.provider);

  @override
  String get conversationId =>
      (origin as ChatThreadControllerProvider).conversationId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
