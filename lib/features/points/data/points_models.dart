// lib/features/points/data/points_models.dart
//
// Модели истории поинтов. Порт ../frontend/src/features/points/schemas.ts.
//
// reason — String (НЕ enum): бэк может добавлять новые reason'ы без падений
// парсинга; неизвестные деградируют до humanize()-метки в reason_meta.dart.
// Пагинация — CursorPagination (DRF, как checkins): cursor в next-URL.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'points_models.freezed.dart';
part 'points_models.g.dart';

@freezed
class PointsTransaction with _$PointsTransaction {
  const factory PointsTransaction({
    required int id,
    required int delta,
    required String reason,
    @JsonKey(name: 'ref_type') @Default('') String refType,
    @JsonKey(name: 'ref_id') int? refId,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _PointsTransaction;

  factory PointsTransaction.fromJson(Map<String, dynamic> json) =>
      _$PointsTransactionFromJson(json);
}

/// Страница истории (CursorPagination DRF). `next` — полный URL с `cursor`.
@freezed
class PointsPage with _$PointsPage {
  const factory PointsPage({
    String? next,
    String? previous,
    @Default(<PointsTransaction>[]) List<PointsTransaction> results,
  }) = _PointsPage;

  factory PointsPage.fromJson(Map<String, dynamic> json) =>
      _$PointsPageFromJson(json);
}
