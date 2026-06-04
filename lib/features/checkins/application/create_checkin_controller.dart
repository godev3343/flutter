// lib/features/checkins/application/create_checkin_controller.dart
//
// Создание чек-ина (порт ../frontend/src/features/checkins/hooks/use-create-checkin.ts).
// После успеха инвалидируем всё, что зависит от чек-ина: ленту друзей, мои
// чек-ины, деталь места и его отзывы, историю поинтов, ачивки, и перезагружаем
// профиль (баланс поинтов в шапке). points_delta/ачивки возвращаем вызывающему
// для тостов (как onSuccess в вебе).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../achievements/application/achievements_controller.dart';
import '../../auth/application/auth_controller.dart';
import '../../feed/application/feed_controller.dart';
import '../../map/application/place_detail_controller.dart';
import '../../points/application/points_controller.dart';
import '../../reviews/application/reviews_controllers.dart';
import '../data/checkin_create_models.dart';
import '../data/checkins_repository.dart';
import 'my_checkins_controller.dart';

part 'create_checkin_controller.g.dart';

@riverpod
class CreateCheckin extends _$CreateCheckin {
  @override
  void build() {}

  /// Создать чек-ин. Бросает DioException на ошибке (вызывающий разбирает {code}).
  Future<CreateCheckinResult> create({
    required String placeId,
    required double lat,
    required double lng,
    String? photoKey,
    String? comment,
  }) async {
    final result = await ref.read(checkinsRepositoryProvider).createCheckin(
          placeId: placeId,
          lat: lat,
          lng: lng,
          photoKey: photoKey,
          comment: comment,
        );

    // Инвалидация зависимых данных (≈ qc.invalidateQueries в вебе).
    ref.invalidate(feedControllerProvider);
    ref.invalidate(myCheckinsControllerProvider);
    ref.invalidate(placeDetailProvider(placeId));
    final placeIdInt = int.tryParse(placeId);
    if (placeIdInt != null) ref.invalidate(placeReviewsProvider(placeIdInt));
    ref.invalidate(pointsHistoryProvider);
    ref.invalidate(achievementsProvider);
    // Баланс поинтов в шапке профиля — перечитываем юзера.
    await ref.read(authControllerProvider.notifier).refreshMe();

    return result;
  }
}
