// lib/features/checkins/presentation/checkin_sheet.dart
//
// Порт ../frontend/src/features/checkins/components/checkin-dialog.tsx.
// Dialog → модальный bottom sheet. На открытии запрашиваем геопозицию (strict —
// без fallback на Астану: чек-ин валиден только из реальных координат ≤100 м).
//   GPS-подсказка (определяем/запрещено/далеко/в радиусе) + фото (media-пайплайн,
//   purpose=checkin) + коммент (≤500). Сабмит заблокирован пока: грузится фото,
//   нет координат, вне радиуса. На photo_not_found — один тихий ретрай (гонка
//   Celery↔primary), затем просим перезагрузить фото.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_toast.dart';
import '../../map/application/user_location_controller.dart';
import '../../map/data/place_models.dart';
import 'package:go_app/features/map/lib/distance.dart';
import '../../media/data/media_models.dart';
import '../../media/presentation/image_picker_field.dart';
import '../application/create_checkin_controller.dart';
import '../data/checkin_create_models.dart';

/// Открывает лист чек-ина для [place].
Future<void> showCheckinSheet(BuildContext context, PlaceDetail place) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    builder: (_) => _CheckinSheet(place: place),
  );
}

class _CheckinSheet extends ConsumerStatefulWidget {
  const _CheckinSheet({required this.place});

  final PlaceDetail place;

  @override
  ConsumerState<_CheckinSheet> createState() => _CheckinSheetState();
}

class _CheckinSheetState extends ConsumerState<_CheckinSheet> {
  late final TextEditingController _comment;
  String _photoUrl = '';
  String? _photoKey;
  bool _photoBusy = false;
  bool _pending = false;
  bool _retried = false;

  @override
  void initState() {
    super.initState();
    _comment = TextEditingController();
    // Запрашиваем геопозицию на открытии (≈ useEffect → request()).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(userLocationControllerProvider.notifier).request();
    });
  }

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  String? _errorCode(Object e) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is Map) return data['code'] as String?;
    }
    return null;
  }

  double? _distance(UserLocationState loc) {
    if (!loc.hasCoords) return null;
    return haversineMeters(
      lat1: loc.lat!,
      lng1: loc.lng!,
      lat2: widget.place.location.lat,
      lng2: widget.place.location.lng,
    );
  }

  Future<void> _submit(UserLocationState loc) async {
    final distance = _distance(loc);
    if (!loc.hasCoords || distance == null) {
      showErrorToast(context, 'Не удалось определить вашу геопозицию');
      return;
    }
    if (distance > kCheckinRadiusMeters) {
      showErrorToast(context, 'Подойдите ближе к месту (≤100 м)');
      return;
    }
    if (_photoBusy) {
      showErrorToast(context, 'Дождитесь окончания обработки фото');
      return;
    }

    setState(() => _pending = true);
    final comment = _comment.text.trim();
    await _create(lat: loc.lat!, lng: loc.lng!, comment: comment);
  }

  Future<void> _create({
    required double lat,
    required double lng,
    required String comment,
  }) async {
    try {
      final result = await ref.read(createCheckinProvider.notifier).create(
            placeId: widget.place.id,
            lat: lat,
            lng: lng,
            photoKey: _photoKey,
            comment: comment.isEmpty ? null : comment,
          );
      if (!mounted) return;
      _showRewardToasts(result);
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      final code = _errorCode(e);

      if (code == 'photo_not_ready') {
        setState(() => _pending = false);
        showErrorToast(
          context,
          'Фото ещё обрабатывается на сервере. Подождите пару секунд и попробуйте снова.',
        );
        return;
      }

      // photo_not_found — гонка Celery↔primary: один тихий ретрай через 800мс.
      if (code == 'photo_not_found' && !_retried && _photoKey != null) {
        _retried = true;
        await Future<void>.delayed(const Duration(milliseconds: 800));
        if (!mounted) return;
        await _create(lat: lat, lng: lng, comment: comment);
        return;
      }
      if (code == 'photo_not_found') {
        setState(() {
          _photoUrl = '';
          _photoKey = null;
          _pending = false;
        });
        showErrorToast(context, 'Фото потеряно на сервере. Загрузите его ещё раз.');
        return;
      }

      setState(() => _pending = false);
      showErrorToast(context, describeApiError(e));
    }
  }

  void _showRewardToasts(CreateCheckinResult result) {
    final delta = result.pointsDelta;
    if (delta != null && delta > 0) {
      showSuccessToast(
        context,
        delta >= 15 ? '+$delta поинтов — бонус!' : '+$delta поинтов',
      );
    }
    for (final ach in result.unlockedAchievements) {
      showSuccessToast(context, '🏆 ${ach.name}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = ref.watch(userLocationControllerProvider);
    final distance = _distance(loc);
    final inRange =
        distance != null && distance <= kCheckinRadiusMeters;
    final submitDisabled = _pending ||
        _photoBusy ||
        loc.status == UserLocationStatus.requesting ||
        !inRange;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 8,
        bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Чек-ин в ${widget.place.name}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            const Text(
              'Добавьте фото и комментарий — необязательно.',
              style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
            ),
            const SizedBox(height: 16),

            const _Label('Фото'),
            const SizedBox(height: 8),
            ImagePickerField(
              purpose: UploadPurpose.checkin,
              value: _photoUrl,
              onChanged: (url, key) => setState(() {
                _photoUrl = url;
                _photoKey = key;
              }),
              onPhaseChanged: (p) => setState(() {
                _photoBusy = p == UploadPhase.uploading ||
                    p == UploadPhase.confirming ||
                    p == UploadPhase.processing;
              }),
            ),
            const SizedBox(height: 16),

            const _Label('Комментарий'),
            const SizedBox(height: 8),
            TextField(
              controller: _comment,
              enabled: !_pending,
              maxLines: 3,
              maxLength: 500,
              decoration: const InputDecoration(
                hintText: 'Как тут?',
                counterText: '',
              ),
            ),
            const SizedBox(height: 12),

            _GpsHint(
              status: loc.status,
              distance: distance,
              inRange: inRange,
              onRetry: () =>
                  ref.read(userLocationControllerProvider.notifier).request(),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _pending
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Отмена'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: submitDisabled ? null : () => _submit(loc),
                    child: Text(_pending ? 'Отправка...' : 'Чек-ин'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// GPS-подсказка (порт GpsHint): статус геолокации и расстояние до места.
class _GpsHint extends StatelessWidget {
  const _GpsHint({
    required this.status,
    required this.distance,
    required this.inRange,
    required this.onRetry,
  });

  final UserLocationStatus status;
  final double? distance;
  final bool inRange;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (status == UserLocationStatus.requesting) {
      return const Text(
        'Определяем геопозицию...',
        style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
      );
    }
    if (status == UserLocationStatus.denied ||
        status == UserLocationStatus.error) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              status == UserLocationStatus.denied
                  ? 'Доступ к геолокации запрещён'
                  : 'Не удалось получить координаты',
              style: const TextStyle(fontSize: 14, color: AppColors.destructive),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Повторить')),
        ],
      );
    }
    if (status == UserLocationStatus.granted && distance != null) {
      final meters = distance!.round();
      return Text(
        inRange
            ? 'В радиусе чек-ина ($meters м)'
            : 'Слишком далеко: $meters м (нужно ≤100)',
        style: TextStyle(
          fontSize: 14,
          color: inRange ? AppColors.primary : AppColors.destructive,
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    );
  }
}
