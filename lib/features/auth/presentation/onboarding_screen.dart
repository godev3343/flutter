// lib/features/auth/presentation/onboarding_screen.dart
//
// Двухэтапный онбординг. Порт ../frontend/src/app/(app)/onboarding/page.tsx.
//
// Step 1 — display_name + bio + consent (POST /api/users/me/onboarding).
//          Бэк проставляет consent_at и is_onboarded=true.
// Step 2 — preferred_vibes (≥1 на фронте, бэк допускает 0..5) +
//          ai_context (опционально, до 500 символов).
//          PUT /api/users/me/preferences → fetchMe для полного юзера.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/network/api_error.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/brand/vibe_selector.dart';
import '../application/auth_controller.dart';
import '../data/auth_repository.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _displayName = TextEditingController();
  final _bio = TextEditingController();
  final _aiContext = TextEditingController();
  bool _consent = false;
  bool _consentError = false;
  bool _submitting = false;

  int _step = 1; // 1 | 2
  List<Vibe> _vibes = const [];

  @override
  void initState() {
    super.initState();
    final state = ref.read(authControllerProvider);
    if (state is AuthAuthenticated) {
      _displayName.text = state.user.displayName.isNotEmpty
          ? state.user.displayName
          : state.user.firstName;
    }
    // Перерисовываем счётчик ai_context при вводе.
    _aiContext.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _displayName.dispose();
    _bio.dispose();
    _aiContext.dispose();
    super.dispose();
  }

  Future<void> _handleStep1() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_consent) {
      // web: ошибка инлайн под чекбоксом (text-destructive), не тост.
      setState(() => _consentError = true);
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref.read(authRepositoryProvider).submitOnboarding(
            displayName: _displayName.text.trim(),
            bio: _bio.text.trim(),
            consent: _consent,
          );
      // signup_completed — как на вебе (track после submitOnboarding, до step 2).
      Analytics.track(AnalyticsEvent.signupCompleted);
      // EDGE-CASE (router-guard): НЕ обновляем auth-состояние после step 1.
      // Бэк уже проставил is_onboarded=true, но если мы вызовем refreshMe,
      // redirect-гард (app_router.dart) увидит isOnboarded==true на /onboarding
      // и тут же уведёт на '/', не дав показать step 2. Поэтому держим
      // локальный stale-стейт и просто переключаем шаг.
      if (mounted) setState(() => _step = 2);
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _handleStep2() async {
    if (_vibes.isEmpty) return; // защита от случайного клика
    setState(() => _submitting = true);
    try {
      await ref.read(authRepositoryProvider).updatePreferences(
            preferredVibes: _vibes,
            aiContext: _aiContext.text.trim(),
          );
      // Step 2 завершён — теперь обновляем auth-состояние. redirect-гард
      // увидит isOnboarded==true и уведёт с /onboarding на '/'.
      await ref.read(authControllerProvider.notifier).refreshMe();
    } catch (e) {
      if (mounted) showErrorToast(context, describeApiError(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);

    // loading (useMe / bootstrap) → центрированный спиннер 32px, border-2, primary.
    if (auth is AuthLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16), // p-4
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 448), // max-w-md
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProgressBar(step: _step),
                  const SizedBox(height: 24), // space-y-6
                  if (_step == 1) ..._step1() else ..._step2(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Step 1 ----------------------------------------------------------------

  List<Widget> _step1() {
    return [
      const _Heading(
        title: 'Расскажи о себе',
        subtitle: 'Это увидят друзья и люди в твоих чек-инах',
      ),
      const SizedBox(height: 24), // space-y-6
      Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _FieldLabel('Имя в приложении'),
            const SizedBox(height: 8), // space-y-2
            TextFormField(
              controller: _displayName,
              enabled: !_submitting,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: const InputDecoration(hintText: 'Например, Aman G.'),
              validator: (v) {
                final t = (v ?? '').trim();
                if (t.length < 2) return 'Минимум 2 символа';
                if (t.length > 100) return 'Максимум 100 символов';
                return null;
              },
            ),
            const SizedBox(height: 16), // space-y-4
            const _FieldLabel('О себе (необязательно)'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _bio,
              enabled: !_submitting,
              decoration: const InputDecoration(hintText: 'Кофе, лонгборд, синтвейв'),
              validator: (v) =>
                  (v ?? '').trim().length > 300 ? 'Максимум 300 символов' : null,
            ),
            const SizedBox(height: 16),
            // Чекбокс consent — flex items-start gap-2. Вся строка кликабельна
            // (label htmlFor в web): расширяет touch-target за пределы 20px.
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              onTap: _submitting
                  ? null
                  : () => setState(() {
                        _consent = !_consent;
                        if (_consent) _consentError = false;
                      }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IgnorePointer(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          value: _consent,
                          onChanged: (_) {},
                          activeColor: AppColors.primary,
                          checkColor: AppColors.primaryForeground,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8), // gap-2
                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 1),
                        child: Text(
                          'Согласен с обработкой персональных данных и Условиями использования',
                          style: TextStyle(
                            fontSize: 12, // text-xs
                            height: 1.5, // leading-relaxed
                            color: AppColors.textDim,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_consentError) ...[
              const SizedBox(height: 8),
              const Text(
                'Нужно согласие на обработку ПДн',
                style: TextStyle(color: AppColors.destructive, fontSize: 12),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _submitting ? null : _handleStep1,
              // web всегда рисует стрелку, при submit меняет только текст.
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(_submitting ? 'Сохраняем...' : 'Дальше'),
                  const SizedBox(width: 8), // ml-2
                  const Icon(LucideIcons.arrowRight, size: 16), // size-4
                ],
              ),
            ),
          ],
        ),
      ),
    ];
  }

  // --- Step 2 ----------------------------------------------------------------

  List<Widget> _step2() {
    return [
      const _Heading(
        title: 'Что тебе по вайбу?',
        subtitle:
            'AI подберёт места и события под твой ритм. До 5 вайбов — можно поменять позже.',
      ),
      const SizedBox(height: 24), // space-y-6
      VibeSelector(
        value: _vibes,
        onChanged: (v) => setState(() => _vibes = v),
        max: 5,
      ),
      const SizedBox(height: 16), // space-y-4
      const _FieldLabel('Расскажи об интересах (необязательно)'),
      const SizedBox(height: 8), // space-y-2
      TextField(
        controller: _aiContext,
        enabled: !_submitting,
        maxLines: 3,
        maxLength: 500, // hard-cap по UTF-16 code units, как web maxLength
        // Счётчик рисуем сами ниже — скрываем встроенный.
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) =>
            null,
        decoration: const InputDecoration(
          hintText: 'Вегетарианец, работаю удалённо, люблю джаз и настолки',
          alignLabelWithHint: true,
        ),
      ),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerLeft,
        child: Text(
          '${_aiContext.text.length} / 500', // UTF-16 code units, как web maxLength
          style: const TextStyle(fontSize: 12, color: AppColors.textDim), // text-xs
        ),
      ),
      const SizedBox(height: 16),
      // Кнопки flex gap-2: «Назад» (outline) + «Поехали» (flex-1).
      Row(
        children: [
          OutlinedButton(
            onPressed: _submitting ? null : () => setState(() => _step = 1),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(LucideIcons.arrowLeft, size: 16), // size-4
                SizedBox(width: 8), // mr-2
                Text('Назад'),
              ],
            ),
          ),
          const SizedBox(width: 8), // gap-2
          Expanded(
            child: FilledButton(
              onPressed:
                  (_vibes.isEmpty || _submitting) ? null : _handleStep2,
              child: Text(_submitting ? 'Сохраняем...' : 'Поехали'),
            ),
          ),
        ],
      ),
    ];
  }
}

/// Прогресс — 2 пилюли h-1 flex-1 rounded-full, gap 6.
class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    Widget pill(bool active) => Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150), // transition-colors
            height: 4, // h-1
            decoration: BoxDecoration(
              color: active ? AppColors.primary : AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(999), // rounded-full
            ),
          ),
        );

    return Row(
      children: [
        pill(step >= 1),
        const SizedBox(width: 6), // gap-1.5
        pill(step >= 2),
      ],
    );
  }
}

/// h1 (text-3xl/700, leading 1.05, letter-spacing -.02em) + подпись (text-sm textDim),
/// центрированы. space-y-2 между title и подписью.
class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 30, // text-3xl
            fontWeight: FontWeight.w700,
            height: 1.05, // leading-[1.05]
            letterSpacing: -0.6, // -.02em ≈ 30 * -0.02
            color: AppColors.foreground,
          ),
        ),
        const SizedBox(height: 8), // space-y-2
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: AppColors.textDim), // text-sm
        ),
      ],
    );
  }
}

/// Лейбл поля (Label из web).
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.foreground,
        ),
      ),
    );
  }
}
