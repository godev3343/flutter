// lib/features/profile/presentation/widgets/profile_edit_sheet.dart
//
// Порт ../frontend/src/features/friends/components/profile-edit-sheet.tsx.
// Полноэкранный sheet редактирования профиля (mobile UX-стратегия из веба):
//   шапка с «Назад к профилю» + заголовок/описание;
//   форма (аватар-URL, имя, био, вайбы, AI-контекст) со скроллом;
//   футер Отмена / Сохранить. Сохранение → PATCH /users/me → refreshMe().
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/brand/vibe_selector.dart';
import '../../../auth/application/auth_controller.dart';
import '../../data/profile_repository.dart';

/// Показывает полноэкранный sheet редактирования профиля.
Future<void> showProfileEditSheet(
  BuildContext context, {
  required String displayName,
  required String bio,
  required String avatarUrl,
  required List<Vibe> preferredVibes,
  required String aiContext,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    showDragHandle: false,
    constraints: const BoxConstraints.expand(),
    builder: (_) => _ProfileEditSheet(
      displayName: displayName,
      bio: bio,
      avatarUrl: avatarUrl,
      preferredVibes: preferredVibes,
      aiContext: aiContext,
    ),
  );
}

class _ProfileEditSheet extends ConsumerStatefulWidget {
  const _ProfileEditSheet({
    required this.displayName,
    required this.bio,
    required this.avatarUrl,
    required this.preferredVibes,
    required this.aiContext,
  });

  final String displayName;
  final String bio;
  final String avatarUrl;
  final List<Vibe> preferredVibes;
  final String aiContext;

  @override
  ConsumerState<_ProfileEditSheet> createState() => _ProfileEditSheetState();
}

class _ProfileEditSheetState extends ConsumerState<_ProfileEditSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _displayName;
  late final TextEditingController _bio;
  late final TextEditingController _avatarUrl;
  late final TextEditingController _aiContext;
  late List<Vibe> _vibes;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _displayName = TextEditingController(text: widget.displayName);
    _bio = TextEditingController(text: widget.bio);
    _avatarUrl = TextEditingController(text: widget.avatarUrl);
    _aiContext = TextEditingController(text: widget.aiContext);
    _vibes = [...widget.preferredVibes];
  }

  @override
  void dispose() {
    _displayName.dispose();
    _bio.dispose();
    _avatarUrl.dispose();
    _aiContext.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(profileRepositoryProvider).updateMe(
            displayName: _displayName.text.trim(),
            bio: _bio.text.trim(),
            avatarUrl: _avatarUrl.text.trim(),
            preferredVibes: _vibes,
            aiContext: _aiContext.text.trim(),
          );
      await ref.read(authControllerProvider.notifier).refreshMe();
      if (mounted) {
        showSuccessToast(context, 'Профиль обновлён');
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SheetHeader: «Назад к профилю» + заголовок + описание.
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _busy ? null : () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.foreground,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: const Icon(LucideIcons.arrowLeft, size: 16),
                  label: const Text('Назад к профилю'),
                ),
              ),
              const SizedBox(height: 8), // mb-2
              const Text(
                'Редактировать профиль',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                'Аватар, имя, био и AI-предпочтения.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),

        // Форма (скролл) — space-y-4, px-4.
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Label('Аватар (ссылка)'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _avatarUrl,
                    enabled: !_busy,
                    decoration: const InputDecoration(
                      hintText: 'https://...',
                    ),
                  ),
                  const SizedBox(height: 16),

                  _Label('Имя'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _displayName,
                    enabled: !_busy,
                    decoration: const InputDecoration(
                      hintText: 'Как вас видят другие',
                    ),
                    validator: (v) {
                      final t = (v ?? '').trim();
                      if (t.length < 2) return 'Минимум 2 символа';
                      if (t.length > 32) return 'Максимум 32 символа';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  _Label('О себе'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _bio,
                    enabled: !_busy,
                    maxLines: 4,
                    maxLength: 280,
                    decoration: const InputDecoration(
                      hintText: 'Несколько слов о себе',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) => (v ?? '').trim().length > 280
                        ? 'Максимум 280 символов'
                        : null,
                  ),
                  const SizedBox(height: 16),

                  _Label('Вайбы (${_vibes.length} / 5)'),
                  const SizedBox(height: 8),
                  VibeSelector(
                    value: _vibes,
                    max: 5,
                    onChanged: (next) => setState(() => _vibes = next),
                  ),
                  const SizedBox(height: 16),

                  _Label('Об интересах (необязательно)'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _aiContext,
                    enabled: !_busy,
                    maxLines: 3,
                    maxLength: 500,
                    decoration: const InputDecoration(
                      hintText: 'Что AI должен знать о тебе',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) => (v ?? '').trim().length > 500
                        ? 'Максимум 500 символов'
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),

        // SheetFooter — Отмена / Сохранить.
        Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            12,
            16,
            12 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy ? null : () => Navigator.of(context).pop(),
                  child: const Text('Отмена'),
                ),
              ),
              const SizedBox(width: 8), // gap-2
              Expanded(
                child: FilledButton(
                  onPressed: _busy ? null : _submit,
                  child: Text(_busy ? 'Сохраняем…' : 'Сохранить'),
                ),
              ),
            ],
          ),
        ),
      ],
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
