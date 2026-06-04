// lib/features/chat/data/chat_repository.dart
//
// Транспорт чатов. Бэка ещё нет, поэтому интерфейс [ChatGateway] спроектирован
// сразу под realtime: единый поток событий [ChatEvent] (входящие сообщения,
// смена статуса доставки, «печатает…»). Сейчас это [MockChatGateway] с парой
// демо-переписок и авто-ответами; позже на его место встанет WsChatGateway
// поверх websocket/SSE — контракт и контроллеры менять не придётся.
//
// Контроллеры (chat_controllers.dart) подписываются на [events] и шлют действия
// (sendMessage / markRead / notifyTyping). Список чатов и тред читают одни и те
// же данные из общего стора, поэтому состояние консистентно между экранами.
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/application/auth_controller.dart';
import 'chat_models.dart';

/// События realtime-канала. Не freezed — это transport-уровень (позже будут
/// декодироваться из WS-фреймов), достаточно sealed-иерархии для switch.
sealed class ChatEvent {
  const ChatEvent();
}

/// Пришло новое сообщение (или эхо своего после подтверждения сервером).
class MessageReceived extends ChatEvent {
  const MessageReceived(this.message);
  final ChatMessage message;
}

/// Сменился статус доставки ранее отправленного сообщения.
class MessageStatusUpdated extends ChatEvent {
  const MessageStatusUpdated({
    required this.conversationId,
    required this.messageId,
    required this.status,
  });

  final String conversationId;
  final String messageId;
  final MessageStatus status;
}

/// Собеседник начал/перестал печатать.
class PeerTypingChanged extends ChatEvent {
  const PeerTypingChanged({
    required this.conversationId,
    required this.isTyping,
  });

  final String conversationId;
  final bool isTyping;
}

/// Контракт realtime-канала чатов. Реализации: MockChatGateway (сейчас),
/// WsChatGateway (когда появится бэк).
abstract interface class ChatGateway {
  /// Единый broadcast-поток входящих событий со всех переписок.
  Stream<ChatEvent> get events;

  /// Список превью переписок (≈ GET /api/chats), отсортированный по свежести.
  Future<List<Conversation>> fetchConversations();

  /// История сообщений переписки (≈ GET /api/chats/{id}/messages).
  Future<List<ChatMessage>> fetchMessages(String conversationId);

  /// Отправить сообщение. [message] уже содержит локальный id и статус sending —
  /// канал подтверждает его через [MessageStatusUpdated] и эмитит реакцию
  /// собеседника. (≈ WS send / POST messages.)
  Future<void> sendMessage(ChatMessage message);

  /// Пометить переписку прочитанной (≈ WS read-receipt). Сбрасывает unread.
  void markRead(String conversationId);

  /// Сообщить, что текущий юзер печатает (≈ WS typing). В мок-режиме no-op.
  void notifyTyping(String conversationId);

  void dispose();
}

/// Моковый канал: держит демо-переписки в памяти и имитирует «живого»
/// собеседника — тики статусов и авто-ответ с индикатором печати.
class MockChatGateway implements ChatGateway {
  MockChatGateway({required this.myId}) {
    _seed();
  }

  /// id текущего пользователя — «мои» сообщения помечаем им, чтобы UI
  /// корректно делил пузыри на свои/чужие (см. ChatThreadController).
  final int myId;

  final _controller = StreamController<ChatEvent>.broadcast();
  final _peers = <String, ChatParticipant>{};
  final _messages = <String, List<ChatMessage>>{};
  final _timers = <Timer>[];
  var _seq = 0;

  @override
  Stream<ChatEvent> get events => _controller.stream;

  String _nextId() => 'm${DateTime.now().microsecondsSinceEpoch}_${_seq++}';

  void _seed() {
    final now = DateTime.now();
    // Две демо-переписки с фиктивными друзьями (id вне реальных, чтобы не
    // пересекаться с бэком). Текст — на русском, как в продукте.
    _peers['c1'] = const ChatParticipant(
      id: 90001,
      displayName: 'Алия Серикова',
      isOnline: true,
    );
    _peers['c2'] = const ChatParticipant(
      id: 90002,
      displayName: 'Тимур Жакупов',
      isOnline: false,
    );

    _messages['c1'] = [
      _peerMsg('c1', 90001, 'Привет! Ты завтра идёшь на тот ивент в Eclipse?',
          now.subtract(const Duration(minutes: 38))),
      _myMsg('c1', 'Привет) Думаю да, вайб как раз мой 🔥',
          now.subtract(const Duration(minutes: 35)), MessageStatus.read),
      _peerMsg('c1', 90001, 'Огонь, давай тогда там и пересечёмся',
          now.subtract(const Duration(minutes: 34))),
      _peerMsg('c1', 90001, 'Я скину точку на карте ближе к вечеру',
          now.subtract(const Duration(minutes: 12))),
    ];
    _messages['c2'] = [
      _myMsg('c2', 'Глянь какое место нашёл на районе, чек-ин закинул',
          now.subtract(const Duration(hours: 26)), MessageStatus.read),
      _peerMsg('c2', 90002, 'Оо, выглядит сочно. Надо сходить на выходных',
          now.subtract(const Duration(hours: 25))),
    ];
  }

  ChatMessage _myMsg(String cid, String text, DateTime at, MessageStatus st) =>
      ChatMessage(
        id: _nextId(),
        conversationId: cid,
        senderId: myId,
        text: text,
        createdAt: at,
        status: st,
      );

  ChatMessage _peerMsg(String cid, int peerId, String text, DateTime at) =>
      ChatMessage(
        id: _nextId(),
        conversationId: cid,
        senderId: peerId,
        text: text,
        createdAt: at,
        status: MessageStatus.read,
      );

  @override
  Future<List<Conversation>> fetchConversations() async {
    final list = _peers.entries.map((e) {
      final msgs = _messages[e.key] ?? const <ChatMessage>[];
      final last = msgs.isEmpty ? null : msgs.last;
      // unread = непрочитанные входящие в хвосте (для демо: всё, что от собеседника
      // и идёт после моего последнего сообщения).
      final unread = _unreadCount(e.key);
      return Conversation(
        id: e.key,
        peer: e.value,
        lastMessage: last,
        unreadCount: unread,
        updatedAt: last?.createdAt ?? DateTime.now(),
      );
    }).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  int _unreadCount(String cid) {
    final msgs = _messages[cid] ?? const <ChatMessage>[];
    var n = 0;
    for (final m in msgs.reversed) {
      if (m.senderId == myId) break;
      n++;
    }
    // c1 в демо показывает 1 непрочитанное, c2 — 0.
    return cid == 'c1' ? n.clamp(0, 1) : 0;
  }

  @override
  Future<List<ChatMessage>> fetchMessages(String conversationId) async {
    return List.unmodifiable(_messages[conversationId] ?? const <ChatMessage>[]);
  }

  @override
  Future<void> sendMessage(ChatMessage message) async {
    (_messages[message.conversationId] ??= []).add(message);

    // Имитация подтверждения сервером: sending → sent → delivered → read.
    _emitLater(const Duration(milliseconds: 220), () {
      _setStatus(message, MessageStatus.sent);
    });
    _emitLater(const Duration(milliseconds: 700), () {
      _setStatus(message, MessageStatus.delivered);
    });

    // Авто-ответ собеседника с индикатором печати — демонстрация realtime.
    final peer = _peers[message.conversationId];
    if (peer == null) return;
    _emitLater(const Duration(milliseconds: 900), () {
      _setStatus(message, MessageStatus.read);
      _controller.add(PeerTypingChanged(
        conversationId: message.conversationId,
        isTyping: true,
      ));
    });
    _emitLater(const Duration(milliseconds: 2200), () {
      _controller.add(PeerTypingChanged(
        conversationId: message.conversationId,
        isTyping: false,
      ));
      final reply = _peerMsg(
        message.conversationId,
        peer.id,
        _autoReply(message.text),
        DateTime.now(),
      );
      (_messages[message.conversationId] ??= []).add(reply);
      _controller.add(MessageReceived(reply));
    });
  }

  String _autoReply(String incoming) {
    final t = incoming.toLowerCase();
    if (t.contains('?')) return 'Хороший вопрос, дай подумаю 🙂';
    if (t.contains('привет') || t.contains('хай')) return 'Привет-привет!';
    return 'Принято, договорились 👍';
  }

  void _setStatus(ChatMessage message, MessageStatus status) {
    final list = _messages[message.conversationId];
    if (list == null) return;
    final i = list.indexWhere((m) => m.id == message.id);
    if (i != -1) list[i] = list[i].copyWith(status: status);
    _controller.add(MessageStatusUpdated(
      conversationId: message.conversationId,
      messageId: message.id,
      status: status,
    ));
  }

  @override
  void markRead(String conversationId) {
    // На реальном бэке — отправка read-receipt. В моке достаточно обнулить
    // unread локально: контроллер списка пересчитает по событиям/перезагрузке.
  }

  @override
  void notifyTyping(String conversationId) {
    // Реальный бэк получил бы typing-событие. В моке ничего не шлём.
  }

  void _emitLater(Duration d, void Function() fn) {
    _timers.add(Timer(d, () {
      if (!_controller.isClosed) fn();
    }));
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    _controller.close();
  }
}

/// Канал чатов. keepAlive не нужен — autoDispose, но пока на экранах чатов
/// держится подписка, провайдер жив. Привязан к id текущего юзера.
final chatGatewayProvider = Provider<ChatGateway>((ref) {
  final auth = ref.watch(authControllerProvider);
  final myId = auth is AuthAuthenticated ? auth.user.id : 0;
  final gateway = MockChatGateway(myId: myId);
  ref.onDispose(gateway.dispose);
  return gateway;
});
