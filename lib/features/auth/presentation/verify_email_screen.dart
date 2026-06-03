// lib/features/auth/presentation/verify_email_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_error.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  final _code = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_code.text.length != 6) {
      showErrorToast(context, 'Введите 6-значный код');
      return;
    }
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).confirmEmailVerification(
            email: widget.email,
            code: _code.text,
          );
      if (!mounted) return;
      showSuccessToast(context, 'Email подтверждён. Войдите.');
      context.go('/login');
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    try {
      await ref
          .read(authRepositoryProvider)
          .requestEmailVerification(widget.email);
      if (mounted) showSuccessToast(context, 'Код отправлен повторно');
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Подтверждение email',
      subtitle: 'Введите код, отправленный на ${widget.email}',
      showBack: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _code,
            enabled: !_loading,
            keyboardType: TextInputType.number,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, letterSpacing: 8),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(hintText: '000000', counterText: ''),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _loading ? null : _confirm,
            child: _loading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Подтвердить'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _loading ? null : _resend,
            child: const Text('Отправить код повторно'),
          ),
        ],
      ),
    );
  }
}
