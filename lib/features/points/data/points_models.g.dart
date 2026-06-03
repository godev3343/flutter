// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'points_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PointsTransactionImpl _$$PointsTransactionImplFromJson(
  Map<String, dynamic> json,
) => _$PointsTransactionImpl(
  id: (json['id'] as num).toInt(),
  delta: (json['delta'] as num).toInt(),
  reason: json['reason'] as String,
  refType: json['ref_type'] as String? ?? '',
  refId: (json['ref_id'] as num?)?.toInt(),
  createdAt: json['created_at'] as String,
);

Map<String, dynamic> _$$PointsTransactionImplToJson(
  _$PointsTransactionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'delta': instance.delta,
  'reason': instance.reason,
  'ref_type': instance.refType,
  'ref_id': instance.refId,
  'created_at': instance.createdAt,
};

_$PointsPageImpl _$$PointsPageImplFromJson(Map<String, dynamic> json) =>
    _$PointsPageImpl(
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results:
          (json['results'] as List<dynamic>?)
              ?.map(
                (e) => PointsTransaction.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <PointsTransaction>[],
    );

Map<String, dynamic> _$$PointsPageImplToJson(_$PointsPageImpl instance) =>
    <String, dynamic>{
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
