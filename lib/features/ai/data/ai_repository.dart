// lib/features/ai/data/ai_repository.dart
//
// Тонкая обёртка над dio. Порт ../frontend/src/features/ai/api.ts.
//   POST /api/ai/recommend {query} → AiResponse
// Sonnet думает 5–15 с — таймаут 30 с. Retry не нужен: AI неидемпотентен,
// платный и rate-limited (10/час). Ошибки (429/502/timeout) разбирает контроллер.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'ai_models.dart';

class AiRepository {
  AiRepository(this._dio);

  final Dio _dio;

  Future<AiResponse> requestRecommendations(String query) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/ai/recommend',
      data: {'query': query},
      options: Options(
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    return AiResponse.fromJson(res.data!);
  }
}

final aiRepositoryProvider = Provider<AiRepository>((ref) {
  return AiRepository(ref.watch(apiClientProvider).dio);
});
