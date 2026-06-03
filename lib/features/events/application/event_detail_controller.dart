// lib/features/events/application/event_detail_controller.dart
//
// Деталь события + кнопка «Иду» (≈ useEventDetail + useAttendance из веба).
//   GET /api/events/{id}/ — деталь;
//   POST/DELETE /api/events/{id}/attendance/ — RSVP, идемпотентно.
// Оптимистично патчим is_going + going-счётчик, при ошибке откатываем +
// rethrow; на успехе синхронизируем из ответа сервера (AttendanceState);
// после — инвалидируем списки афиши (карта/лента подберут счётчик при рефетче).
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/event_models.dart';
import '../data/events_repository.dart';
import 'events_list_controller.dart';

part 'event_detail_controller.g.dart';

@riverpod
class EventDetailController extends _$EventDetailController {
  @override
  Future<EventDetail> build(String id) {
    return ref.watch(eventsRepositoryProvider).fetchEventDetail(id);
  }

  /// Оптимистичный RSVP. [going] — целевое состояние (true = «иду»).
  Future<void> toggleAttendance({required bool going}) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final delta = going ? 1 : -1;
    final optimistic = current.copyWith(
      isGoing: going,
      attendeesCount: current.attendeesCount.copyWith(
        going: (current.attendeesCount.going + delta).clamp(0, 1 << 31),
      ),
    );
    state = AsyncData(optimistic);

    final repo = ref.read(eventsRepositoryProvider);
    try {
      final res =
          going ? await repo.markGoing(id) : await repo.cancelAttendance(id);
      // Сервер вернул полное состояние — синхронизируем из ответа.
      state = AsyncData(
        current.copyWith(
          isGoing: res.isGoing,
          attendeesCount: current.attendeesCount.copyWith(going: res.attendeesCount),
          friendsAttending: res.friendsAttending,
        ),
      );
    } catch (_) {
      // Откат к снимку до мутации.
      state = AsyncData(current);
      rethrow;
    }
    // Лёгкий refresh списков афиши (≈ onSettled invalidate eventsKeys.all).
    ref.invalidate(eventsListControllerProvider);
  }
}
