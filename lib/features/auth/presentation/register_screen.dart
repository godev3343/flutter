// lib/features/auth/presentation/register_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_spinner.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

// registerSchema (../frontend): email .email(); first_name trim min(1) max(100);
// password min(8) max(128). zod считает длину по UTF-16 code units (.length).
final _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _firstName.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    final email = _email.text.trim();
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.register(
        email: email,
        firstName: _firstName.text.trim(),
        password: _password.text,
      );
      // Бэк сам шлёт код при регистрации; дублирующий вызов — best-effort
      // на случай, если шаг проглотился. Rate-limit обрабатывается тихо.
      try {
        await repo.requestEmailVerification(email);
      } catch (_) {
        // глотаем — юзер сможет переотправить с verify-email
      }
      if (!mounted) return;
      context.replace('/verify-email?email=${Uri.encodeComponent(email)}');
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Создать аккаунт',
      subtitle: 'Минимум формальностей',
      showBack: true,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _firstName,
              enabled: !_submitting,
              autofillHints: const [AutofillHints.givenName],
              decoration: const InputDecoration(hintText: 'Имя'),
              validator: (v) {
                final t = (v ?? '').trim();
                if (t.isEmpty) return 'Введите имя';
                if (t.length > 100) return 'Слишком длинное имя';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              enabled: !_submitting,
              keyboardType: TextInputType.emailAddress,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(hintText: 'Email'),
              validator: (v) => (v == null || !_emailRe.hasMatch(v.trim()))
                  ? 'Некорректный email'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _password,
              enabled: !_submitting,
              obscureText: true,
              autofillHints: const [AutofillHints.newPassword],
              decoration: const InputDecoration(hintText: 'Пароль'),
              validator: (v) {
                if (v == null || v.length < 8) return 'Минимум 8 символов';
                if (v.length > 128) return 'Слишком длинный пароль';
                return null;
              },
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const AppSpinner()
                  : const Text('Создать аккаунт'),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Уже есть аккаунт?',
                    style: TextStyle(color: AppColors.textMute)),
                TextButton(
                  // Симметрично login.push('/register'): если пришли push-ом —
                  // возвращаемся pop-ом, иначе явный переход на /login.
                  onPressed: _submitting
                      ? null
                      : () => context.canPop()
                          ? context.pop()
                          : context.go('/login'),
                  child: const Text('Войти'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
