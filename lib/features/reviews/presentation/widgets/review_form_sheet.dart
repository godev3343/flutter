// lib/features/reviews/presentation/widgets/review_form_sheet.dart
//
// Порт ../frontend/src/features/reviews/components/review-form-dialog.tsx.
// Dialog → модальный bottom sheet (как profile_edit_sheet).
//   Заголовок «Оставить отзыв»/«Редактировать отзыв» + описание;
//   RatingInput (5 звёзд) + инлайн-ошибка «Поставьте оценку» при rating<1;
//   Textarea (maxLines 4, maxLength 2000);
//   footer: «Отмена» (ghost) + submit (Опубликовать/Сохранить/Сохранение...).
// Submit: create → ReviewsActions.create + toast «Отзыв опубликован»;
//   edit → частичный patch только из изменённых полей (пустой → закрыть);
//   update → toast «Отзыв обновлён». 409 review_exists → info-toast + закрыть.
//   Фото (необязательно) — ImagePicker(purpose=review): на create шлём photo_key,
//   на edit — только если фото менялось (photoTouched), null = удалить.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../media/data/media_models.dart';
import '../../../media/presentation/image_picker_field.dart';
import '../../application/reviews_controllers.dart';
import '../../data/review_models.dart';
import 'rating_input.dart';

/// Открывает форму отзыва (создание или [editing]-редактирование) как bottom sheet.
Future<void> showReviewFormSheet(
  BuildContext context, {
  required int placeId,
  Review? editing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    builder: (_) => _ReviewFormSheet(placeId: placeId, editing: editing),
  );
}

class _ReviewFormSheet extends ConsumerStatefulWidget {
  const _ReviewFormSheet({required this.placeId, this.editing});

  final int placeId;
  final Review? editing;

  @override
  ConsumerState<_ReviewFormSheet> createState() => _ReviewFormSheetState();
}

class _ReviewFormSheetState extends ConsumerState<_ReviewFormSheet> {
  late int _rating;
  late final TextEditingController _text;
  bool _ratingError = false;
  bool _pending = false;

  // Фото отзыва (media-пайплайн). photoKey идёт на бэк; photoTouched — менялось ли
  // фото (на edit шлём photo_key только если да); photoBusy — идёт ли загрузка.
  late String _photoUrl;
  String? _photoKey;
  bool _photoTouched = false;
  bool _photoBusy = false;

  bool get _isEdit => widget.editing != null;

  @override
  void initState() {
    super.initState();
    _rating = widget.editing?.rating ?? 0;
    _text = TextEditingController(text: widget.editing?.text ?? '');
    _photoUrl = widget.editing?.photoUrl ?? '';
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  /// Достаёт код ошибки бэка ({code: "..."}) из DioException.
  String? _errorCode(Object e) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is Map) return data['code'] as String?;
    }
    return null;
  }

  Future<void> _submit() async {
    if (_rating < 1) {
      setState(() => _ratingError = true);
      return;
    }
    setState(() => _pending = true);
    final actions = ref.read(reviewsActionsProvider(widget.placeId).notifier);
    final text = _text.text;

    try {
      if (_isEdit) {
        final editing = widget.editing!;
        final ratingChanged = _rating != editing.rating ? _rating : null;
        final textChanged = text != editing.text ? text : null;
        // photo_key шлём только если фото менялось (null = удалить, строка = заменить).
        final input = _photoTouched
            ? UpdateReviewInput(
                rating: ratingChanged,
                text: textChanged,
                photoKey: _photoKey,
              )
            : UpdateReviewInput(rating: ratingChanged, text: textChanged);
        if (input.isEmpty) {
          _close();
          return;
        }
        await actions.update(editing.id, input);
        if (mounted) {
          showSuccessToast(context, 'Отзыв обновлён');
          _close();
        }
      } else {
        await actions.create(rating: _rating, text: text, photoKey: _photoKey);
        if (mounted) {
          showSuccessToast(context, 'Отзыв опубликован');
          _close();
        }
      }
    } catch (e) {
      if (!mounted) return;
      // 409 review_exists → подсказать найти свой отзыв и закрыть.
      if (_errorCode(e) == 'review_exists') {
        showInfoToast(
          context,
          'Вы уже оставляли отзыв на это место. Найдите его в списке и нажмите «Редактировать».',
        );
        _close();
        return;
      }
      showErrorToast(context, describeApiError(e));
      setState(() => _pending = false);
    }
  }

  void _close() {
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final submitDisabled = _pending || _rating < 1 || _photoBusy;
    final submitLabel = _pending
        ? 'Сохранение...'
        : _isEdit
            ? 'Сохранить'
            : 'Опубликовать';

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 8,
        bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _isEdit ? 'Редактировать отзыв' : 'Оставить отзыв',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'Поделитесь впечатлениями — оценка обязательна.',
            style: TextStyle(fontSize: 14, color: AppColors.mutedForeground),
          ),
          const SizedBox(height: 16), // gap-4

          // Оценка
          const _Label('Оценка'),
          const SizedBox(height: 8), // gap-2
          RatingInput(
            rating: _rating,
            onChanged: (n) => setState(() {
              _rating = n;
              _ratingError = false;
            }),
          ),
          if (_ratingError) ...[
            const SizedBox(height: 8),
            const Text(
              'Поставьте оценку',
              style: TextStyle(fontSize: 12, color: AppColors.destructive),
            ),
          ],
          const SizedBox(height: 16),

          // Комментарий
          const _Label('Комментарий'),
          const SizedBox(height: 8),
          TextField(
            controller: _text,
            enabled: !_pending,
            maxLines: 4,
            maxLength: 2000,
            decoration: const InputDecoration(
              hintText: 'Что понравилось, что нет...',
              alignLabelWithHint: true,
              counterText: '',
            ),
          ),
          const SizedBox(height: 16),

          // Фото (необязательно)
          const _Label('Фото (необязательно)'),
          const SizedBox(height: 8),
          ImagePickerField(
            purpose: UploadPurpose.review,
            value: _photoUrl,
            onChanged: (url, key) => setState(() {
              _photoUrl = url;
              _photoKey = key;
              _photoTouched = true;
            }),
            onPhaseChanged: (p) => setState(() {
              _photoBusy = p == UploadPhase.uploading ||
                  p == UploadPhase.confirming ||
                  p == UploadPhase.processing;
            }),
          ),
          const SizedBox(height: 16),

          // footer — Отмена / submit
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _pending ? null : _close,
                  child: const Text('Отмена'),
                ),
              ),
              const SizedBox(width: 8), // gap-2
              Expanded(
                child: FilledButton(
                  onPressed: submitDisabled ? null : _submit,
                  child: Text(submitLabel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
