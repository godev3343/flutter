// lib/features/map/application/vibe_filter_controller.dart
//
// Выбранные вайб-фильтры карты (≈ use-vibe-filter из веба, zustand-флаги).
// Пустой набор = «все» (без фильтра). Тап по чипу — toggle.
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/model/vibe.dart';

part 'vibe_filter_controller.g.dart';

@riverpod
class VibeFilter extends _$VibeFilter {
  @override
  Set<Vibe> build() => const {};

  void toggle(Vibe vibe) {
    final next = {...state};
    if (!next.remove(vibe)) next.add(vibe);
    state = next;
  }

  void clear() => state = const {};
}
