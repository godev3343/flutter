// lib/features/auth/presentation/verify_email_screen.dart
//
// Подтверждение email. Порт ../frontend/src/app/(auth)/verify-email/page.tsx.
// 6-слотовый OTP (web: input-otp / InputOTPSlot), таймер resend 60с,
// confirm → редирект на /login (см. SPEC-MISMATCH ниже).
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_spinner.dart';
import '../../../core/widgets/app_toast.dart';
import '../data/auth_repository.dart';
import 'auth_scaffold.dart';

// RESEND_TIMEOUT = 60 (web).
const _resendTimeout = 60;

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key, required this.email});

  final String email;

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  final _code = TextEditingController();
  final _focus = FocusNode();
  bool _submitting = false;
  String? _codeError;

  // обратный отсчёт для повторной отправки (web: useEffect setTimeout 1000мс)
  int _resendIn = _resendTimeout;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // mount: если пришли без email — назад на /login (web: router.replace).
    if (widget.email.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.go('/login');
      });
      return;
    }
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _resendIn = _resendTimeout;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_resendIn <= 0) {
        t.cancel();
        return;
      }
      setState(() => _resendIn--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    // Гард от повторного входа: onChanged может прийти дважды (автозаполнение
    // SMS / быстрый ввод) — иначе улетят два параллельных confirm-запроса.
    if (_submitting) return;
    // Валидация: code regex /^\d{6}$/ → «6 цифр» (инлайн, text-destructive).
    if (!RegExp(r'^\d{6}$').hasMatch(_code.text)) {
      setState(() => _codeError = '6 цифр');
      return;
    }
    setState(() {
      _codeError = null;
      _submitting = true;
    });
    try {
      await ref.read(authRepositoryProvider).confirmEmailVerification(
            email: widget.email,
            code: _code.text,
          );
      if (!mounted) return;
      showSuccessToast(context, 'Email подтверждён');
      // SPEC-MISMATCH: web делает router.replace('/onboarding'), но после
      // confirm юзер ещё НЕ залогинен (register/confirm не отдают токены).
      // На мобайле router-guard уводит unauthenticated на /login, поэтому
      // ведём на /login явно — корректнее web-цели /onboarding.
      context.go('/login');
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _resend() async {
    try {
      await ref
          .read(authRepositoryProvider)
          .requestEmailVerification(widget.email);
      if (!mounted) return;
      showSuccessToast(context, 'Код отправлен ещё раз');
      setState(_startTimer); // сброс таймера на 60
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    // h1 «Подтвердите email» 24/600 + подпись с email-акцентом — по центру
    // (web: div.space-y-2.text-center). AuthScaffold выравнивает по левому
    // краю, поэтому заголовок/подпись рисуем внутри child по центру.
    return AuthScaffold(
      title: 'Подтвердите email',
      showBack: true,
      centerHeader: true,
      subtitleWidget: Text.rich(
        TextSpan(
          style: const TextStyle(color: AppColors.textDim, fontSize: 14),
          children: [
            const TextSpan(text: 'Код отправлен на '),
            TextSpan(
              text: widget.email,
              style: const TextStyle(color: AppColors.foreground),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // form.space-y-4 → блок items-center gap-2: Label + OTP + ошибка.
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Код из письма',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              _OtpInput(
                controller: _code,
                focusNode: _focus,
                enabled: !_submitting,
                hasError: _codeError != null,
                onChanged: (v) {
                  if (_codeError != null) setState(() => _codeError = null);
                  if (v.length == 6) _confirm();
                },
              ),
              if (_codeError != null) ...[
                const SizedBox(height: 8),
                Text(
                  _codeError!,
                  style: const TextStyle(
                    color: AppColors.destructive,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _submitting ? null : _confirm,
            child: _submitting
                ? const AppSpinner()
                : const Text('Подтвердить'),
          ),
          const SizedBox(height: 24),
          // resend по центру, variant=link, disabled пока таймер > 0.
          Center(
            child: TextButton(
              onPressed: (_submitting || _resendIn > 0) ? null : _resend,
              child: Text(
                _resendIn > 0
                    ? 'Отправить снова через $_resendInс'
                    : 'Отправить код снова',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 6-слотовый OTP-инпут. Порт components/ui/input-otp (InputOTPSlot×6):
/// слитная группа со скруглёнными краями, активный слот — primary-бордер.
/// Реальный ввод идёт в невидимый [EditableText] поверх слотов.
class _OtpInput extends StatefulWidget {
  const _OtpInput({
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.hasError,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final bool hasError;
  final ValueChanged<String> onChanged;

  @override
  State<_OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<_OtpInput> {
  static const int _length = 6;
  static const double _slotW = 44;
  static const double _slotH = 52;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChange);
    widget.focusNode.addListener(_onFocus);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChange);
    widget.focusNode.removeListener(_onFocus);
    super.dispose();
  }

  void _onChange() => setState(() {});
  void _onFocus() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final value = widget.controller.text;
    final focused = widget.focusNode.hasFocus;
    final activeIndex = value.length.clamp(0, _length - 1);

    return Stack(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_length, (i) {
            final char = i < value.length ? value[i] : '';
            // активный слот = позиция курсора при фокусе (web data-[active]).
            final isActive = focused && i == activeIndex && value.length < _length;
            final isLast = i == _length - 1;
            final isFirst = i == 0;

            final Color borderColor;
            if (widget.hasError) {
              borderColor = AppColors.destructive;
            } else if (isActive) {
              borderColor = AppColors.primary; // border-ring
            } else {
              borderColor = AppColors.border; // border-input
            }

            // web: активный слот получает кольцо ring-3 (ring-ring/50),
            // при ошибке — ring-destructive/20.
            final List<BoxShadow> glow = isActive
                ? [
                    BoxShadow(
                      color: widget.hasError
                          ? AppColors.destructive.withValues(alpha: 0.2)
                          : AppColors.primary.withValues(alpha: 0.5),
                      spreadRadius: 3,
                    ),
                  ]
                : const [];

            return _Slot(
              width: _slotW,
              height: _slotH,
              isFirst: isFirst,
              isLast: isLast,
              isActive: isActive,
              borderColor: borderColor,
              glow: glow,
              char: char,
            );
          }),
        ),
        // невидимое реальное поле ввода поверх слотов.
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: widget.controller,
              focusNode: widget.focusNode,
              enabled: widget.enabled,
              keyboardType: TextInputType.number,
              // web OTP не автофокусится — клавиатура поднимается по тапу на слоты.
              autofocus: false,
              showCursor: false,
              enableInteractiveSelection: false,
              maxLength: _length,
              decoration: const InputDecoration(
                counterText: '',
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_length),
              ],
              onChanged: widget.onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({
    required this.width,
    required this.height,
    required this.isFirst,
    required this.isLast,
    required this.isActive,
    required this.borderColor,
    required this.glow,
    required this.char,
  });

  final double width;
  final double height;
  final bool isFirst;
  final bool isLast;
  final bool isActive;
  final Color borderColor;
  final List<BoxShadow> glow;
  final String char;

  @override
  Widget build(BuildContext context) {
    // Слитная группа: левый бордер только у первого, скругление у краёв.
    const radius = Radius.circular(AppRadius.lg); // rounded-lg
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.inputTranslucent, // dark:bg-input/30
        boxShadow: glow,
        border: Border(
          top: BorderSide(color: borderColor),
          bottom: BorderSide(color: borderColor),
          right: BorderSide(color: borderColor),
          left: isFirst
              ? BorderSide(color: borderColor)
              : BorderSide.none,
        ),
        borderRadius: BorderRadius.horizontal(
          left: isFirst ? radius : Radius.zero,
          right: isLast ? radius : Radius.zero,
        ),
      ),
      child: Text(
        char,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColors.foreground,
        ),
      ),
    );
  }
}
