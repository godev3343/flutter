// lib/features/chat/application/chat_controllers.dart
//
// Riverpod-провайдеры фичи «Чаты». Оба контроллера подписываются на realtime-
// поток [ChatGateway.events] и обновляют состояние реактивно (≈ react-query +
// websocket-инвалидация):
//   ConversationsController — список превью переписок (свежие сверху, unread);
//   ChatThreadController(id) — лента сообщений + флаг «собеседник печатает»,
//     с оптимистичной отправкой (мгновенный пузырь status=sending → sent…).
//   currentUserId — id текущего юзера для деления пузырей на свои/чужие.
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/application/auth_controller.dart';
import '../data/chat_models.dart';
import '../data/chat_repository.dart';

part 'chat_controllers.g.dart';

/// id залогиненного юзера (0, если сессии нет). Используется в UI и при
/// создании оптимистичных сообщений.
@riverpod
int currentUserId(CurrentUserIdRef ref) {
  final auth = ref.watch(authControllerProvider);
  return auth is AuthAuthenticated ? auth.user.id : 0;
}

/// Список переписок. Слушает поток: входящее сообщение поднимает чат наверх и
/// увеличивает unread, смена статуса обновляет превью последнего сообщения.
@riverpod
class ConversationsController extends _$ConversationsController {
  @override
  Future<List<Conversation>> build() async {
    final gateway = ref.watch(chatGatewayProvider);
    final sub = gateway.events.listen(_onEvent);
    ref.onDispose(sub.cancel);
    return gateway.fetchConversations();
  }

  void _onEvent(ChatEvent event) {
    switch (event) {
      case MessageReceived(:final message):
        _applyLastMessage(message, bumpUnread: message.senderId != _myId);
      case MessageStatusUpdated():
      case PeerTypingChanged():
        break;
    }
  }

  int get _myId => ref.read(currentUserIdProvider);

  /// Обновляет превью переписки и поднимает её наверх списка.
  void _applyLastMessage(ChatMessage message, {required bool bumpUnread}) {
    final list = state.valueOrNull;
    if (list == null) return;
    final i = list.indexWhere((c) => c.id == message.conversationId);
    if (i == -1) return;
    final updated = list[i].copyWith(
      lastMessage: message,
      updatedAt: message.createdAt,
      unreadCount: bumpUnread ? list[i].unreadCount + 1 : list[i].unreadCount,
    );
    final next = [...list]..removeAt(i);
    next.insert(0, updated);
    state = AsyncData(next);
  }

  /// Сбросить unread при открытии переписки (≈ markRead).
  void clearUnread(String conversationId) {
    final list = state.valueOrNull;
    if (list == null) return;
    state = AsyncData([
      for (final c in list)
        c.id == conversationId ? c.copyWith(unreadCount: 0) : c,
    ]);
  }
}

/// Состояние треда: лента сообщений + индикатор «собеседник печатает».
class ChatThreadState {
  const ChatThreadState({required this.messages, this.peerTyping = false});

  final List<ChatMessage> messages;
  final bool peerTyping;

  ChatThreadState copyWith({List<ChatMessage>? messages, bool? peerTyping}) {
    return ChatThreadState(
      messages: messages ?? this.messages,
      peerTyping: peerTyping ?? this.peerTyping,
    );
  }
}

/// Лента одной переписки. Family по conversationId. Подписка на поток отфильтрована
/// по этой переписке; вход на экран помечает её прочитанной.
@riverpod
class ChatThreadController extends _$ChatThreadController {
  ChatGateway get _gateway => ref.read(chatGatewayProvider);

  @override
  Future<ChatThreadState> build(String conversationId) async {
    final gateway = ref.watch(chatGatewayProvider);
    final sub = gateway.events
        .where((e) => _belongsHere(e, conversationId))
        .listen(_onEvent);
    ref.onDispose(sub.cancel);

    final messages = await gateway.fetchMessages(conversationId);

    // Побочные эффекты (read-receipt + сброс unread в списке) — после билда:
    // мутировать другой провайдер во время build() Riverpod запрещает.
    Future.microtask(() {
      try {
        gateway.markRead(conversationId);
        ref.read(conversationsControllerProvider.notifier)
            .clearUnread(conversationId);
      } catch (_) {
        /* тред закрыли до микротаски — провайдер уже disposed, игнорируем */
      }
    });

    return ChatThreadState(messages: messages);
  }

  bool _belongsHere(ChatEvent e, String id) => switch (e) {
        MessageReceived(:final message) => message.conversationId == id,
        MessageStatusUpdated(:final conversationId) => conversationId == id,
        PeerTypingChanged(:final conversationId) => conversationId == id,
      };

  void _onEvent(ChatEvent event) {
    final current = state.valueOrNull;
    if (current == null) return;
    switch (event) {
      case MessageReceived(:final message):
        // Не дублируем своё эхо: если id уже в ленте — пропускаем.
        if (current.messages.any((m) => m.id == message.id)) return;
        state = AsyncData(current.copyWith(
          messages: [...current.messages, message],
        ));
      case MessageStatusUpdated(:final messageId, :final status):
        state = AsyncData(current.copyWith(
          messages: [
            for (final m in current.messages)
              m.id == messageId ? m.copyWith(status: status) : m,
          ],
        ));
      case PeerTypingChanged(:final isTyping):
        state = AsyncData(current.copyWith(peerTyping: isTyping));
    }
  }

  /// Оптимистичная отправка: пузырь появляется сразу (status=sending), затем
  /// канал прогоняет его через sent→delivered→read и шлёт авто-ответ.
  Future<void> send(String text) async {
    final body = text.trim();
    if (body.isEmpty) return;
    final current = state.valueOrNull;
    if (current == null) return;

    final message = ChatMessage(
      id: 'local_${DateTime.now().microsecondsSinceEpoch}',
      conversationId: conversationId,
      senderId: ref.read(currentUserIdProvider),
      text: body,
      createdAt: DateTime.now(),
      status: MessageStatus.sending,
    );
    state = AsyncData(current.copyWith(
      messages: [...current.messages, message],
    ));
    ref.read(conversationsControllerProvider.notifier)
        .clearUnread(conversationId);

    try {
      await _gateway.sendMessage(message);
    } catch (_) {
      final snap = state.valueOrNull;
      if (snap == null) return;
      state = AsyncData(snap.copyWith(
        messages: [
          for (final m in snap.messages)
            m.id == message.id ? m.copyWith(status: MessageStatus.failed) : m,
        ],
      ));
    }
  }

  void notifyTyping() => _gateway.notifyTyping(conversationId);
}
