// lib/features/auth/presentation/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_toast.dart';
import '../application/auth_controller.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _displayName = TextEditingController();
  final _bio = TextEditingController();
  bool _consent = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final state = ref.read(authControllerProvider);
    if (state is AuthAuthenticated) {
      _displayName.text = state.user.displayName.isNotEmpty
          ? state.user.displayName
          : state.user.firstName;
    }
  }

  @override
  void dispose() {
    _displayName.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_consent) {
      showErrorToast(context, 'Нужно согласие на обработку ПДн');
      return;
    }
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).submitOnboarding(
            displayName: _displayName.text.trim(),
            bio: _bio.text.trim(),
            consent: _consent,
          );
      // Перечитываем полный профиль — роутер уведёт на / по is_onboarded.
      await ref.read(authControllerProvider.notifier).refreshMe();
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Знакомимся',
      subtitle: 'Расскажите немного о себе',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _displayName,
              enabled: !_loading,
              decoration: const InputDecoration(hintText: 'Отображаемое имя'),
              validator: (v) =>
                  (v == null || v.trim().length < 2) ? 'Минимум 2 символа' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _bio,
              enabled: !_loading,
              maxLines: 3,
              maxLength: 300,
              decoration: const InputDecoration(
                hintText: 'О себе (необязательно)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 4),
            CheckboxListTile(
              value: _consent,
              onChanged:
                  _loading ? null : (v) => setState(() => _consent = v ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.primary,
              checkColor: AppColors.primaryForeground,
              title: const Text(
                'Согласен на обработку персональных данных',
                style: TextStyle(fontSize: 13, color: AppColors.textDim),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Продолжить'),
            ),
          ],
        ),
      ),
    );
  }
}
