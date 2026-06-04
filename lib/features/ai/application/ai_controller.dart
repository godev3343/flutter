// lib/features/ai/application/ai_controller.dart
//
// Стейт AI-чата (порт ../frontend/src/features/ai/hooks/use-ai-recommend.ts +
// локальный chat-стейт из ai-chat-sheet.tsx). Держит список сообщений, флаг
// «думаю» и текст ошибки. Ошибки маппим по статусу: 429 → лимит (с retry-after),
// 502 → плохой вывод модели, timeout → долго думает, иначе generic. Чат не
// персистится — живёт пока открыт лист (как useState в вебе).
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/ai_models.dart';
import '../data/ai_repository.dart';

part 'ai_controller.g.dart';

class AiChatState {
  const AiChatState({
    this.messages = const [],
    this.isPending = false,
    this.error,
  });

  final List<ChatMessage> messages;
  final bool isPending;
  final String? error;

  bool get isEmpty => messages.isEmpty && !isPending && error == null;

  AiChatState copyWith({
    List<ChatMessage>? messages,
    bool? isPending,
    String? error,
    bool clearError = false,
  }) {
    return AiChatState(
      messages: messages ?? this.messages,
      isPending: isPending ?? this.isPending,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

@riverpod
class AiController extends _$AiController {
  int _seq = 0;

  @override
  AiChatState build() => const AiChatState();

  String _nextId() => 'm_${_seq++}';

  Future<void> send(String query) async {
    final text = query.trim();
    if (text.isEmpty || state.isPending) return;

    state = state.copyWith(
      messages: [...state.messages, UserMessage(_nextId(), text)],
      isPending: true,
      clearError: true,
    );

    try {
      final resp =
          await ref.read(aiRepositoryProvider).requestRecommendations(text);
      state = state.copyWith(
        messages: [
          ...state.messages,
          AssistantMessage(_nextId(), resp.items),
        ],
        isPending: false,
      );
    } catch (e) {
      state = state.copyWith(isPending: false, error: _mapError(e));
    }
  }

  /// Сбросить чат (при закрытии листа — как unmount компонента в вебе).
  void reset() => state = const AiChatState();

  /// Маппинг ошибки в человекочитаемое сообщение (порт mapError).
  String _mapError(Object e) {
    if (e is! DioException) {
      return 'Не удалось получить ответ. Проверьте интернет.';
    }
    switch (e.type) {
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.connectionTimeout:
        return 'AI думает дольше обычного. Попробуйте ещё раз.';
      case DioExceptionType.connectionError:
        return 'Не удалось получить ответ. Проверьте интернет.';
      default:
        break;
    }
    final status = e.response?.statusCode;
    if (status == 429) {
      final retryAfter =
          int.tryParse(e.response?.headers.value('retry-after') ?? '');
      return (retryAfter != null && retryAfter > 0)
          ? 'Лимит 10 запросов в час. Попробуйте через $retryAfter сек.'
          : 'Лимит 10 запросов в час. Попробуйте позже.';
    }
    if (status == 502) {
      return 'AI ответил странно. Попробуйте переформулировать запрос.';
    }
    if (status != null) {
      return 'Ошибка сервера ($status). Попробуйте ещё раз.';
    }
    return 'Не удалось получить ответ. Проверьте интернет.';
  }
}
