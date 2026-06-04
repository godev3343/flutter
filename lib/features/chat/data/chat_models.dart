// lib/features/chat/data/chat_models.dart
//
// Модели фичи «Чаты» (личные переписки между друзьями). Бэка пока нет — модели
// сразу спроектированы под realtime: статусы доставки (sending→…→read), флаг
// онлайна собеседника, ISO-таймстемпы. snake_case полей маппим через JsonKey,
// чтобы будущий REST/WS-бэк парсился без изменений (см. chat_repository.dart).
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_models.freezed.dart';
part 'chat_models.g.dart';

/// Статус доставки исходящего сообщения (как в Telegram/WhatsApp).
/// Realtime-канал будет присылать переходы через [MessageStatusUpdated]:
///   sending — оптимистично добавлено локально, ещё не подтверждено сервером;
///   sent     — сервер принял;
///   delivered — доставлено устройству собеседника;
///   read     — собеседник прочитал;
///   failed   — отправка не удалась (показываем кнопку повтора).
enum MessageStatus {
  @JsonValue('sending')
  sending,
  @JsonValue('sent')
  sent,
  @JsonValue('delivered')
  delivered,
  @JsonValue('read')
  read,
  @JsonValue('failed')
  failed,
}

/// Собеседник в личном чате (1:1). Подмножество PublicUser + presence-поля.
@freezed
class ChatParticipant with _$ChatParticipant {
  const factory ChatParticipant({
    required int id,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @JsonKey(name: 'avatar_url') @Default('') String avatarUrl,
    // Presence для realtime: онлайн-точка на аватаре + строка статуса в шапке.
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,
  }) = _ChatParticipant;

  factory ChatParticipant.fromJson(Map<String, dynamic> json) =>
      _$ChatParticipantFromJson(json);
}

/// Одно сообщение. `senderId` сравниваем с id текущего юзера, чтобы понять
/// «моё/чужое» (см. ChatThreadController). id — строковый: оптимистичные
/// сообщения получают локальный id до подтверждения сервером.
@freezed
class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    @JsonKey(name: 'conversation_id') required String conversationId,
    @JsonKey(name: 'sender_id') required int senderId,
    @Default('') String text,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @Default(MessageStatus.sent) MessageStatus status,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}

/// Превью переписки для списка чатов: собеседник + последнее сообщение +
/// счётчик непрочитанных. Сортируем по updatedAt (свежие сверху).
@freezed
class Conversation with _$Conversation {
  const factory Conversation({
    required String id,
    required ChatParticipant peer,
    @JsonKey(name: 'last_message') ChatMessage? lastMessage,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Conversation;

  factory Conversation.fromJson(Map<String, dynamic> json) =>
      _$ConversationFromJson(json);
}
