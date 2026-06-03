// lib/features/media/presentation/image_picker_field.dart
//
// Порт ../frontend/src/features/media/image-picker.tsx.
// Дроп-зона (на мобайле — тап → галерея) с превью, прогрессом и удалением.
//   rounded → круглая превьюшка 128 (аватар); иначе rounded-md.
//   Колбэк onChange(public_url, key); onPhaseChange — чтобы форма блокировала
//   сабмит пока фото в работе (бэк отбивает photo_not_ready).
// Ресайз/сжатие делаем на пике (image_picker maxWidth/maxHeight/imageQuality),
// что заменяет клиентский compress веба; image_picker отдаёт JPEG.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/media_models.dart';
import '../data/media_repository.dart';

class ImagePickerField extends ConsumerStatefulWidget {
  const ImagePickerField({
    super.key,
    required this.purpose,
    required this.value,
    required this.onChanged,
    this.onPhaseChanged,
    this.label,
    this.rounded = false,
  });

  final UploadPurpose purpose;

  /// Текущий public_url (пустая строка = фото нет).
  final String value;

  /// Передаёт public_url (или "" при удалении) и key (или null).
  final void Function(String publicUrl, String? key) onChanged;

  /// Колбэк фазы — внешняя форма блокирует сабмит, пока фото грузится.
  final void Function(UploadPhase phase)? onPhaseChanged;

  final String? label;

  /// Круглая превьюшка (для аватаров).
  final bool rounded;

  @override
  ConsumerState<ImagePickerField> createState() => _ImagePickerFieldState();
}

class _ImagePickerFieldState extends ConsumerState<ImagePickerField> {
  UploadPhase _phase = UploadPhase.idle;
  double _progress = 0;
  Uint8List? _localPreview;

  bool get _isBusy =>
      _phase == UploadPhase.uploading ||
      _phase == UploadPhase.confirming ||
      _phase == UploadPhase.processing;

  void _setPhase(UploadPhase p) {
    if (!mounted) return;
    setState(() => _phase = p);
    widget.onPhaseChanged?.call(p);
  }

  String _phaseLabel(UploadPhase p) {
    switch (p) {
      case UploadPhase.uploading:
        return 'Загружаем...';
      case UploadPhase.confirming:
        return 'Подтверждаем...';
      case UploadPhase.processing:
        return 'Обрабатываем...';
      default:
        return '';
    }
  }

  Future<void> _pick() async {
    if (_isBusy) return;
    final XFile? file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      // ресайз до 2048 (web MAX_RESIZE_DIMENSION) + перекодирование в JPEG.
      maxWidth: kMaxResizeDimension.toDouble(),
      maxHeight: kMaxResizeDimension.toDouble(),
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() {
      _localPreview = bytes;
      _progress = 0;
    });

    try {
      final result = await ref.read(mediaRepositoryProvider).uploadImage(
            bytes: bytes,
            // image_picker с imageQuality отдаёт JPEG — Content-Type фиксирован.
            contentType: 'image/jpeg',
            purpose: widget.purpose,
            onPhase: _setPhase,
            onProgress: (p) {
              if (mounted) setState(() => _progress = p);
            },
          );
      if (!mounted) return;
      widget.onChanged(result.publicUrl, result.key);
      showSuccessToast(context, 'Фото загружено');
    } on MediaException catch (e) {
      if (!mounted) return;
      _setPhase(UploadPhase.error);
      setState(() => _localPreview = null);
      showErrorToast(context, e.message);
    } catch (_) {
      if (!mounted) return;
      _setPhase(UploadPhase.error);
      setState(() => _localPreview = null);
      showErrorToast(context, 'Не удалось загрузить фото.');
    }
  }

  void _remove() {
    setState(() {
      _localPreview = null;
      _progress = 0;
    });
    _setPhase(UploadPhase.idle);
    widget.onChanged('', null);
  }

  @override
  Widget build(BuildContext context) {
    final hasPreview = _localPreview != null || widget.value.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8), // space-y-2
        ],
        Opacity(
          opacity: _isBusy ? 0.80 : 1, // is_busy → opacity-80
          child: InkWell(
            onTap: _isBusy ? null : _pick,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24), // p-6
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg
                border: Border.all(
                  // border-2 border-dashed border-muted-foreground/25.
                  color: AppColors.mutedForeground.withValues(alpha: 0.25),
                  width: 2,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (hasPreview)
                    _Preview(
                      bytes: _localPreview,
                      url: widget.value,
                      rounded: widget.rounded,
                      onRemove: _isBusy ? null : _remove,
                    )
                  else
                    const _EmptyState(),
                  if (_isBusy) _BusyOverlay(phase: _phase, progress: _progress, label: _phaseLabel(_phase)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Превью: круглое 128 для аватара, иначе rounded-md (макс высота 192).
class _Preview extends StatelessWidget {
  const _Preview({
    required this.bytes,
    required this.url,
    required this.rounded,
    required this.onRemove,
  });

  final Uint8List? bytes;
  final String url;
  final bool rounded;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final Widget image = bytes != null
        ? Image.memory(bytes!, fit: BoxFit.cover)
        : Image.network(url, fit: BoxFit.cover);

    final Widget framed = rounded
        ? ClipOval(
            child: SizedBox(width: 128, height: 128, child: image), // h-32 w-32
          )
        : ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md), // rounded-md
            // max-w-full object-cover: full-width 192-тол превью (как фото в
            // review_card); double.infinity резолвится в ширину контейнера.
            child: SizedBox(
              width: double.infinity,
              height: 192, // h-48
              child: image,
            ),
          );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        framed,
        if (onRemove != null)
          Positioned(
            right: -8, // -right-2
            top: -8, // -top-2
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                padding: const EdgeInsets.all(4), // p-1
                decoration: BoxDecoration(
                  color: AppColors.background,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(color: AppColors.shadowFloat, blurRadius: 8),
                  ],
                ),
                child: const Icon(LucideIcons.x, size: 16), // size-4
              ),
            ),
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(LucideIcons.upload, size: 32, color: AppColors.mutedForeground), // size-8
        SizedBox(height: 8), // gap-2
        Text(
          'Нажми, чтобы выбрать фото',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
        ),
        SizedBox(height: 4),
        Text(
          'JPEG, PNG, WebP · до 10 МБ',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: AppColors.mutedForeground),
        ),
      ],
    );
  }
}

/// Оверлей загрузки: bg-background/70 + спиннер + фаза + прогресс при uploading.
class _BusyOverlay extends StatelessWidget {
  const _BusyOverlay({
    required this.phase,
    required this.progress,
    required this.label,
  });

  final UploadPhase phase;
  final double progress;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.70),
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 24, // size-6
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8), // gap-2
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.mutedForeground,
              ),
            ),
            if (phase == UploadPhase.uploading) ...[
              const SizedBox(height: 8),
              SizedBox(
                width: 128, // w-32
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 4, // h-1
                    backgroundColor: AppColors.surfaceHi,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
