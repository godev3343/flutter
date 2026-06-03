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
import '../../../core/model/vibe.dart';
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

    // Аватар (1:1 с web friends/api.ts): на PATCH /me шлём avatar_asset_id, не URL.
    //   - непустой URL с asset_id (.../avatars/{id}/...) → avatar_asset_id;
    //   - пустой URL (пользователь удалил фото в ImagePicker) → null (сброс аватара);
    //   - непустой URL без asset_id (google-аватар и т.п.) → поле не шлём.
    if (avatarUrl.isEmpty) {
      payload['avatar_asset_id'] = null;
    } else {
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
