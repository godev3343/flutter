// lib/features/auth/presentation/forgot_password_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  bool _loading = false;

  /// Двухрежимность как на web (флаг `sent`): false — форма, true — экран
  /// «Письмо отправлено». URL не задействован.
  bool _sent = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .requestPasswordReset(_email.text.trim());
      if (mounted) setState(() => _sent = true);
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_sent) {
      // Режим успеха (web: div.space-y-4 text-center).
      return AuthScaffold(
        title: 'Письмо отправлено',
        centerHeader: true,
        subtitle:
            'Если такой email зарегистрирован — ссылка для сброса пришла в почту.',
        child: Center(
          child: TextButton(
            onPressed: () => context.go('/login'),
            child: const Text(
              '← Назад ко входу',
              style: TextStyle(color: AppColors.primary),
            ),
          ),
        ),
      );
    }

    // Режим формы (web: div.space-y-6).
    return AuthScaffold(
      title: 'Восстановление пароля',
      subtitle: 'Отправим ссылку на твой email',
      centerHeader: true,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _email,
              enabled: !_loading,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(hintText: 'Email'),
              validator: (v) =>
                  (v == null || !v.contains('@')) ? 'Некорректный email' : null,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const _Spinner()
                  : const Text('Отправить ссылку'),
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: _loading ? null : () => context.go('/login'),
                child: const Text(
                  '← Назад ко входу',
                  style: TextStyle(color: AppColors.textMute),
                ),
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
            strokeWidth: 2, color: AppColors.primaryForeground),
      );
}
