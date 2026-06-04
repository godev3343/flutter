// lib/features/ai/data/ai_models.dart
//
// Модели AI-рекомендаций. Порт ../frontend/src/features/ai/schemas.ts.
// Контракт: POST /api/ai/recommend {query} → {items[], request_id}.
// items[].place_id (int на бэке) → String; vibe_match (массив строк) →
// первый известный Vibe для подсветки (модель может галлюцинировать вайб
// не из enum — фильтруем). Чат-сообщения локальные (не персистятся).
import '../../../core/model/vibe.dart';
import '../../map/data/place_models.dart' show vibeFromSlug;

/// Одна рекомендация места от AI.
class AiRecommendation {
  const AiRecommendation({
    required this.placeId,
    required this.name,
    required this.reasoning,
    this.vibeMatch,
  });

  final String placeId;
  final String name;
  final String reasoning;

  /// Primary-вайб для подсветки (первый известный из vibe_match) либо null.
  final Vibe? vibeMatch;

  factory AiRecommendation.fromJson(Map<String, dynamic> j) {
    final raw = (j['vibe_match'] as List<dynamic>? ?? const [])
        .map((e) => vibeFromSlug(e as String?))
        .whereType<Vibe>()
        .toList(growable: false);
    return AiRecommendation(
      placeId: j['place_id']?.toString() ?? '',
      name: (j['name'] ?? '') as String,
      reasoning: (j['reasoning'] ?? '') as String,
      vibeMatch: raw.isNotEmpty ? raw.first : null,
    );
  }
}

/// Ответ POST /api/ai/recommend.
class AiResponse {
  const AiResponse({required this.items, required this.requestId});

  final List<AiRecommendation> items;
  final int requestId;

  factory AiResponse.fromJson(Map<String, dynamic> j) {
    final items = (j['items'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(AiRecommendation.fromJson)
        .toList(growable: false);
    return AiResponse(
      items: items,
      requestId: (j['request_id'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Локальное состояние чата (per EPIC 8.5 — не персистится).
sealed class ChatMessage {
  const ChatMessage(this.id);
  final String id;
}

class UserMessage extends ChatMessage {
  const UserMessage(super.id, this.text);
  final String text;
}

class AssistantMessage extends ChatMessage {
  const AssistantMessage(super.id, this.recommendations);
  final List<AiRecommendation> recommendations;
}
