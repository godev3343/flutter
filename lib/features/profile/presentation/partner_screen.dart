// lib/features/profile/presentation/partner_screen.dart
//
// Порт ../frontend/src/app/(app)/profile/partner/page.tsx.
// Статический экран-заглушка «Go for Business». API/Riverpod не нужны.
// container max-w-2xl space-y-8 p-4 pb-28:
//   ← Назад в профиль; header (моно-лейбл + h1 + параграф);
//   «Преимущества» (4 карточки PERKS); «Тарифы» (2 плана PLANS); сноска.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_toast.dart';

/// Преимущества (PERKS) — иконка/заголовок/текст, дословно из источника.
const _perks = <(IconData, String, String)>[
  (
    LucideIcons.mapPin,
    'Верификация места',
    'Заглушка: подтверждённая карточка с логотипом и приоритетом на карте.',
  ),
  (
    LucideIcons.barChart3,
    'Аналитика вайбов',
    'Заглушка: кто и с каким настроением приходит, пики по часам.',
  ),
  (
    LucideIcons.megaphone,
    'Промо и афиша',
    'Заглушка: продвижение событий заведения в ленте и рекомендациях.',
  ),
  (
    LucideIcons.headphones,
    'Поддержка',
    'Заглушка: персональный менеджер и приоритетный ответ.',
  ),
];

/// Тарифы (PLANS) — имя, цена, фичи, featured.
const _plans = <(String, String, List<String>, bool)>[
  (
    'Старт',
    '19 900 ₸ / мес',
    ['1 заведение', 'Базовая аналитика', 'До 3 промо в месяц'],
    false,
  ),
  (
    'Бизнес',
    '49 900 ₸ / мес',
    ['До 5 заведений', 'Полная аналитика вайбов', 'Безлимит промо', 'Менеджер'],
    true,
  ),
];

class PartnerScreen extends StatelessWidget {
  const PartnerScreen({super.key});

  void _handleContact(BuildContext context) {
    showInfoToast(
      context,
      'Спасибо за интерес',
      description: 'Форма для партнёров скоро появится. Заглушка для демо.',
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
                  icon: LucideIcons.store,
                  text: 'для партнёров · b2b',
                  color: AppColors.primary,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Go for Business',
                  style: TextStyle(
                    fontSize: 30, // text-3xl
                    fontWeight: FontWeight.w700,
                    height: 1.05, // leading-[1.05]
                    letterSpacing: -0.6, // ls -.02em ≈ 30 * -0.02
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Заглушка-текст: приведи живую аудиторию Астаны в своё '
                  'заведение — с реальной картиной настроений и продвижением '
                  'событий.',
                  style: TextStyle(fontSize: 14, color: AppColors.textDim),
                ),

                const SizedBox(height: 32), // space-y-8

                // Преимущества — один столбец gap-3
                for (var i = 0; i < _perks.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12), // gap-3
                  _PerkCard(
                    icon: _perks[i].$1,
                    title: _perks[i].$2,
                    text: _perks[i].$3,
                  ),
                ],

                const SizedBox(height: 32), // space-y-8

                // Тарифы
                const _MonoLabel(text: 'тарифы'),
                const SizedBox(height: 12), // space-y-3
                for (var i = 0; i < _plans.length; i++) ...[
                  if (i > 0) const SizedBox(height: 16), // gap-4
                  _PlanCard(
                    name: _plans[i].$1,
                    price: _plans[i].$2,
                    features: _plans[i].$3,
                    featured: _plans[i].$4,
                    onSelect: () => _handleContact(context),
                  ),
                ],

                const SizedBox(height: 32), // space-y-8

                const Text(
                  'Заглушка. Цены и условия — демонстрационные.',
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

/// Карточка преимущества: rounded-xl border bg-card p-4.
class _PerkCard extends StatelessWidget {
  const _PerkCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16), // p-4
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // круг size-9 rounded-full bg-secondary
          Container(
            width: 36, // size-9
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.secondary,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: AppColors.primary), // size-4
          ),
          const SizedBox(height: 12), // mt-3
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600, // font-semibold
            ),
          ),
          const SizedBox(height: 4), // mt-1
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: AppColors.textDim),
          ),
        ],
      ),
    );
  }
}

/// Карточка тарифа (PlanBody): rounded-2xl p-5.
/// featured → двойная радиалка (бирюза + lime поверх surface) + glow-кнопка.
class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.name,
    required this.price,
    required this.features,
    required this.featured,
    required this.onSelect,
  });

  final String name;
  final String price;
  final List<String> features;
  final bool featured;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: const EdgeInsets.all(20), // p-5
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // заголовок flex justify-between
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600, // font-semibold
                ),
              ),
              if (featured)
                const _MonoLabel(text: 'популярный', color: AppColors.primary),
            ],
          ),
          const SizedBox(height: 4), // mt-1
          Text(
            price,
            style: const TextStyle(
              fontSize: 20, // text-xl
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16), // mt-4
          // фичи space-y-2
          for (var i = 0; i < features.length; i++) ...[
            if (i > 0) const SizedBox(height: 8), // space-y-2
            _FeatureRow(text: features[i]),
          ],
          const SizedBox(height: 20), // mt-5
          SizedBox(
            width: double.infinity, // w-full
            child: featured
                ? DecoratedBox(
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
                      onPressed: onSelect,
                      child: const Text('Оставить заявку'),
                    ),
                  )
                : FilledButton(
                    onPressed: onSelect,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.secondaryForeground,
                    ),
                    child: const Text('Оставить заявку'),
                  ),
          ),
        ],
      ),
    );

    if (!featured) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppRadius.xl2), // rounded-2xl = 32
        ),
        child: body,
      );
    }

    // featured: блобы бирюза@22% (верх-лево) + lime@18% (низ-право) поверх surface.
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl2),
      child: ColoredBox(
        color: AppColors.surface,
        child: Stack(
          children: [
            _blob(Alignment.topLeft, Vibe.networking.color, 0.22, 1.2),
            _blob(Alignment.bottomRight, AppColors.primary, 0.18, 0.9),
            body,
          ],
        ),
      ),
    );
  }
}

/// Строка фичи: Check size-4 text-primary + текст text-sm.
class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // items-start
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2), // mt-0.5
          child: Icon(LucideIcons.check, size: 16, color: AppColors.primary),
        ),
        const SizedBox(width: 8), // gap-2
        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 14)),
        ),
      ],
    );
  }
}

/// Радиальный блоб для featured-фонов (порт _gradientLayers из profile_header).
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
