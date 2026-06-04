// lib/features/map/application/place_detail_controller.dart
//
// Деталь места по id (≈ use-place-detail из веба). Family по placeId.
// Открывается из тапа по маркеру и из AI-рекомендации («Открыть на карте»).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/place_models.dart';
import '../data/places_repository.dart';

part 'place_detail_controller.g.dart';

@riverpod
Future<PlaceDetail> placeDetail(PlaceDetailRef ref, String placeId) async {
  return ref.watch(placesRepositoryProvider).fetchPlaceDetail(placeId);
}
