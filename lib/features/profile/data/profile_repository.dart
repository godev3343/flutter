// lib/features/profile/data/profile_repository.dart
//
// Редактирование своего профиля. Порт ../frontend/src/features/friends/api.ts::updateMe.
//   PATCH /api/users/me  (UserMeUpdateSerializer)
// Бэк принимает display_name, bio, preferred_vibes, ai_context, avatar_asset_id.
// avatar_url НЕ принимается напрямую — парсим asset_id из R2-URL формата
// ".../avatars/{asset_id}/...". Пустая строка → avatar_asset_id: null.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/data/auth_models.dart';

class ProfileRepository {
  ProfileRepository(this._dio);

  final Dio _dio;

  Future<User> updateMe({
    required String displayName,
    required String bio,
    required String avatarUrl,
    required List<Vibe> preferredVibes,
    required String aiContext,
  }) async {
    final payload = <String, dynamic>{
      'display_name': displayName,
      'bio': bio,
      'preferred_vibes': preferredVibes.map((v) => v.name).toList(),
      'ai_context': aiContext,
    };

    // Аватар: в ../frontend (schemas.ts) avatar НЕ шлётся на PATCH /me — он
    // меняется отдельным upload-флоу. Шлём avatar_asset_id ТОЛЬКО когда в URL
    // реально есть asset_id (.../avatars/{id}/...). Пустой URL — поле НЕ шлём
    // (раньше слался avatar_asset_id:null → риск случайного сброса аватара).
    // Полная сверка контракта — после медиа-пайплайна (PORT_FOLLOWUPS).
    if (avatarUrl.isNotEmpty) {
      final match = RegExp(r'/avatars/(\d+)/').firstMatch(avatarUrl);
      if (match != null) {
        payload['avatar_asset_id'] = int.parse(match.group(1)!);
      }
    }

    final res = await _dio.patch<Map<String, dynamic>>(
      '/api/users/me',
      data: payload,
    );
    return User.fromJson(res.data!);
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(apiClientProvider).dio);
});
