// lib/features/profile/presentation/subscription_screen.dart
//
// Порт ../frontend/src/app/(app)/profile/subscription/page.tsx.
// Статический экран-заглушка «Go Premium». API/Riverpod не нужны.
// container max-w-2xl space-y-8 p-4 pb-28:
//   ← Назад в профиль; header; Premium-карточка (featured, lime-радиалка);
//   Free-карточка (border bg-card); сноска.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';

/// Premium-фичи (дословно из источника).
const _premiumFeatures = <String>[
  'Безлимитные AI-рекомендации мест и людей',
  'Расширенные фильтры по вайбам и времени',
  'Приоритет в Connect — тебя видят раньше',
  'Ранний доступ к закрытым ивентам',
  'Бейдж Premium в профиле',
];

/// Free-фичи (дословно из источника).
const _freeFeatures = <String>[
  'Карта вайбов и чек-ины',
  'Базовые AI-рекомендации',
  'До 10 друзей в Connect',
];

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  void _handleSubscribe(BuildContext context) {
    showInfoToast(
      context,
      'Оплата скоро будет доступна',
      description: 'Подключаем платёжный провайдер. Заглушка для демо.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 672), // max-w-2xl
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 112), // p-4 pb-28
              children: [
                // ← Назад в профиль
                _BackLink(onTap: () => context.go('/profile')),

                const SizedBox(height: 32), // space-y-8

                // header space-y-2
                const _MonoLabel(
                  icon: LucideIcons.sparkles,
                  text: 'для пользователей',
                  color: AppColors.primary,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Go Premium',
                  style: TextStyle(
                    fontSize: 30, // text-3xl
                    fontWeight: FontWeight.w700,
                    height: 1.05, // leading-[1.05]
                    letterSpacing: -0.6, // ls -.02em
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Больше AI, меньше шума. Заглушка-текст про то, как премиум '
                  'делает карту города персональной именно под твою волну.',
                  style: TextStyle(fontSize: 14, color: AppColors.textDim),
                ),

                const SizedBox(height: 32), // space-y-8

                _PremiumCard(onSubscribe: () => _handleSubscribe(context)),

                const SizedBox(height: 32), // space-y-8

                const _FreeCard(),

                const SizedBox(height: 32), // space-y-8

                const Text(
                  'Заглушка. Отмена в любой момент, без скрытых платежей.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.textMute),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Premium-карточка (featured): rounded-2xl p-6, lime+маджента-радиалка.
class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.onSubscribe});

  final VoidCallback onSubscribe;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: const EdgeInsets.all(24), // p-6
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // блок цены
          const _MonoLabel(
            icon: LucideIcons.crown,
            text: 'premium',
            color: AppColors.primary,
          ),
          const SizedBox(height: 4), // space-y-1
          const Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '990 ₸',
                style: TextStyle(
                  fontSize: 30, // text-3xl
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 6), // gap-1.5
              _MonoLabel(text: '/ мес'),
            ],
          ),
          const SizedBox(height: 20), // mt-5
          // PREMIUM_FEATURES space-y-2.5
          for (var i = 0; i < _premiumFeatures.length; i++) ...[
            if (i > 0) const SizedBox(height: 10), // space-y-2.5
            _FeatureRow(text: _premiumFeatures[i], primary: true),
          ],
          const SizedBox(height: 24), // mt-6
          SizedBox(
            width: double.infinity, // w-full
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: FilledButton(
                onPressed: onSubscribe,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52), // size-lg
                ),
                child: const Text('Оформить Premium'),
              ),
            ),
          ),
        ],
      ),
    );

    // lime@22% (верх-лево) + musical-маджента@16% (низ-право) поверх surface.
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      child: ColoredBox(
        color: AppColors.surface,
        child: Stack(
          children: [
            _blob(Alignment.topLeft, AppColors.primary, 0.22, 1.2),
            _blob(Alignment.bottomRight, Vibe.musical.color, 0.16, 0.9),
            body,
          ],
        ),
      ),
    );
  }
}

/// Free-карточка: rounded-2xl border bg-card p-6.
class _FreeCard extends StatelessWidget {
  const _FreeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24), // p-6
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // заголовок flex justify-between (baseline)
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              _MonoLabel(text: 'free · текущий план'),
              Text(
                '0 ₸',
                style: TextStyle(
                  fontSize: 14, // text-sm
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDim,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16), // mt-4
          // FREE_FEATURES space-y-2.5
          for (var i = 0; i < _freeFeatures.length; i++) ...[
            if (i > 0) const SizedBox(height: 10), // space-y-2.5
            _FeatureRow(text: _freeFeatures[i], primary: false),
          ],
        ],
      ),
    );
  }
}

/// «← Назад в профиль» — ArrowLeft size-4 + text-sm text-muted-foreground.
class _BackLink extends StatelessWidget {
  const _BackLink({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.arrowLeft, size: 16, color: AppColors.textDim),
          SizedBox(width: 4), // gap-1
          Text(
            'Назад в профиль',
            style: TextStyle(fontSize: 14, color: AppColors.textDim),
          ),
        ],
      ),
    );
  }
}

/// Моно-лейбл: UPPERCASE, letter-spacing .08em, опц. иконка size-3.5 (14).
class _MonoLabel extends StatelessWidget {
  const _MonoLabel({
    required this.text,
    this.icon,
    this.color = AppColors.textMute,
  });

  final String text;
  final IconData? icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.96, // .08em ≈ 12 * 0.08
      color: color,
    );
    final label = Text(text.toUpperCase(), style: style);
    if (icon == null) return label;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color), // size-3.5
        const SizedBox(width: 6), // gap-1.5
        label,
      ],
    );
  }
}

/// Строка фичи: Check size-4 (primary для premium, textDim для free) + текст.
class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.text, required this.primary});

  final String text;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final color = primary ? AppColors.primary : AppColors.textDim;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // items-start
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2), // mt-0.5
          child: Icon(LucideIcons.check, size: 16, color: color),
        ),
        const SizedBox(width: 10), // gap-2.5
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: primary ? null : AppColors.textDim,
            ),
          ),
        ),
      ],
    );
  }
}

/// Радиальный блоб для featured-фона (порт _gradientLayers из profile_header).
Widget _blob(Alignment center, Color color, double opacity, double radius) {
  return Positioned.fill(
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: center,
          radius: radius,
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: 0),
          ],
          stops: const [0.0, 0.6],
        ),
      ),
    ),
  );
}
