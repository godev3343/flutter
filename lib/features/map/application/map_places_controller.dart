// lib/features/map/application/map_places_controller.dart
//
// Маркеры мест в видимой области карты (≈ use-places из веба).
//   mapBbox      — текущий bbox (карта пишет его на camera-idle, дебаунс — в экране).
//   mapPlaces    — реактивно грузит маркеры по bbox + выбранным вайбам;
//                  watch на оба → смена фильтра/области → рефетч (как queryKey).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../events/data/event_models.dart';
import '../../events/data/events_repository.dart';
import '../data/place_models.dart';
import '../data/places_repository.dart';
import 'vibe_filter_controller.dart';

part 'map_places_controller.g.dart';

/// Текущий bbox карты. null до первого camera-idle.
@riverpod
class MapBbox extends _$MapBbox {
  @override
  Bbox? build() => null;

  void update(Bbox bbox) {
    if (state == bbox) return; // округление до 3 знаков гасит микродвижения
    state = bbox;
  }
}

/// Маркеры в видимой области под текущий фильтр вайбов.
@riverpod
Future<List<PlaceMarker>> mapPlaces(MapPlacesRef ref) async {
  final bbox = ref.watch(mapBboxProvider);
  final vibes = ref.watch(vibeFilterProvider);
  if (bbox == null) return const [];
  return ref.watch(placesRepositoryProvider).fetchPlaces(bbox, vibes);
}

/// Показывать ли события поверх карты (тумблер «События» в фильтре).
@riverpod
class ShowEvents extends _$ShowEvents {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

/// События в видимой области (≈ useEvents(bbox, vibes, enabled=showEvents)).
/// Грузим только когда тумблер включён; иначе пустой список.
@riverpod
Future<List<EventMarker>> mapEvents(MapEventsRef ref) async {
  if (!ref.watch(showEventsProvider)) return const [];
  final bbox = ref.watch(mapBboxProvider);
  if (bbox == null) return const [];
  final vibes = ref.watch(vibeFilterProvider);
  return ref.watch(eventsRepositoryProvider).fetchEventsByBbox(
        bbox: bbox.toQuery(),
        vibes: vibes.map((v) => v.name).toList(),
      );
}
