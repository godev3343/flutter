// lib/features/events/application/events_list_controller.dart
//
// Бесконечный список афиши (≈ useEventsList из веба, useInfiniteQuery).
// Эндпоинт GET /api/events/. Без bbox — афиша как лента. Накапливаем страницы;
// hasNext/offset берём из next-URL (LimitOffsetPagination).
// Параметризован пресетом даты (family) — смена пресета пересоздаёт провайдер
// и грузит заново, как новый queryKey в react-query.
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/event_models.dart';
import '../data/events_repository.dart';
import 'event_date_filter.dart';

part 'events_list_controller.g.dart';

/// Накопленное состояние списка афиши.
class EventsListState {
  const EventsListState({
    required this.items,
    required this.nextOffset,
    this.isFetchingNext = false,
    this.hasNextError = false,
  });

  final List<EventMarker> items;
  final String? nextOffset;
  final bool isFetchingNext;

  /// Догрузка упала — ждём ручного retry (≈ isFetchNextPageError).
  final bool hasNextError;

  bool get hasNext => nextOffset != null;

  EventsListState copyWith({
    List<EventMarker>? items,
    String? nextOffset,
    bool? isFetchingNext,
    bool? hasNextError,
  }) {
    return EventsListState(
      items: items ?? this.items,
      nextOffset: nextOffset ?? this.nextOffset,
      isFetchingNext: isFetchingNext ?? this.isFetchingNext,
      hasNextError: hasNextError ?? this.hasNextError,
    );
  }
}

@riverpod
class EventsListController extends _$EventsListController {
  @override
  Future<EventsListState> build(DateFilterPreset preset) async {
    final page = await ref.watch(eventsRepositoryProvider).fetchEvents(
          date: presetToRange(preset),
        );
    return EventsListState(
      items: page.results,
      nextOffset: extractEventsOffset(page.next),
    );
  }

  /// Догрузка следующей страницы (≈ fetchNextPage). Идемпотентна.
  /// При ошибке выставляет [hasNextError] и не дёргает API до [retryNext] —
  /// иначе скролл у края при стабильной ошибке молотил бы запросы в цикле.
  Future<void> fetchNext() async {
    final current = state.valueOrNull;
    if (current == null ||
        !current.hasNext ||
        current.isFetchingNext ||
        current.hasNextError) {
      return;
    }

    state = AsyncData(current.copyWith(isFetchingNext: true));
    try {
      final page = await ref.read(eventsRepositoryProvider).fetchEvents(
            date: presetToRange(preset),
            offset: current.nextOffset,
          );
      state = AsyncData(
        EventsListState(
          items: [...current.items, ...page.results],
          nextOffset: extractEventsOffset(page.next),
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(isFetchingNext: false, hasNextError: true),
      );
    }
  }

  /// Повторить догрузку после ошибки (тап по «Повторить»).
  void retryNext() {
    final current = state.valueOrNull;
    if (current == null || !current.hasNextError) return;
    state = AsyncData(current.copyWith(hasNextError: false));
    fetchNext();
  }
}
