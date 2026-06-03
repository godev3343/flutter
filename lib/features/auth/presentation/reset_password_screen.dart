// lib/features/auth/presentation/reset_password_screen.dart
//
// Новый пароль. Порт ../frontend/src/app/(auth)/reset-password/page.tsx.
// token приходит из ссылки в письме (?token=...). Если токена нет — на mount
// редирект на /forgot-password (web: useEffect router.replace('/forgot-password')).
// password_confirm — только клиентская валидация совпадения, на бэк не уходит.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key, this.token = ''});

  /// Токен из ссылки в письме (?token=...).
  final String token;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    // mount: если пришли без токена — на /forgot-password (защита, web parity).
    if (widget.token.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/forgot-password');
      });
    }
  }

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  // passwordSchema: min(8) «Минимум 8 символов» / max(128) «Слишком длинный пароль».
  String? _validatePassword(String? v) {
    if (v == null || v.length < 8) return 'Минимум 8 символов';
    if (v.length > 128) return 'Слишком длинный пароль';
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      // password_confirm НЕ отправляется на бэк — только клиентская проверка.
      await ref.read(authRepositoryProvider).confirmPasswordReset(
            token: widget.token,
            password: _password.text,
          );
      if (!mounted) return;
      showSuccessToast(context, 'Пароль обновлён, войди заново');
      context.go('/login');
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // h1 «Новый пароль» 24/600 по центру (web: div.space-y-2.text-center, без подписи).
    return AuthScaffold(
      title: 'Новый пароль',
      showBack: true,
      centerHeader: true,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Поле «Новый пароль» (id=password, type=password, new-password).
            TextFormField(
              controller: _password,
              enabled: !_submitting,
              obscureText: true,
              autofillHints: const [AutofillHints.newPassword],
              decoration: const InputDecoration(hintText: 'Новый пароль'),
              validator: _validatePassword,
            ),
            const SizedBox(height: 12),
            // Поле «Повтори пароль» (id=password_confirm). Refine: совпадение.
            TextFormField(
              controller: _confirm,
              enabled: !_submitting,
              obscureText: true,
              autofillHints: const [AutofillHints.newPassword],
              decoration: const InputDecoration(hintText: 'Повтори пароль'),
              validator: (v) =>
                  v != _password.text ? 'Пароли не совпадают' : null,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 20),
            // Button w-full: «Сохранить пароль» / при submit «Сохраняем...».
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const _Spinner()
                  : const Text('Сохранить пароль'),
            ),
            const SizedBox(height: 24),
            // Низ: ссылка «← Назад» (/login), text-sm hover:text-foreground.
            Center(
              child: TextButton(
                onPressed: _submitting ? null : () => context.go('/login'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.textMute,
                ),
                child: const Text('← Назад'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Spinner extends StatelessWidget {
  const _Spinner();

  @override
  Widget build(BuildContext context) => const SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primaryForeground,
        ),
      );
}
