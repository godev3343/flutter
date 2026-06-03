// lib/core/widgets/app_shell.dart
//
// Floating glass pill TabBar (порт ../frontend/src/components/layout/bottom-nav.tsx):
//   bottom-6 left-3 right-3 → Positioned(bottom:24, left:12, right:12);
//   h-16 → высота 64; rounded-xl → radius 24; .glass → blur(24)+glassBg+border;
//   shadow-float → мягкая тень. 6 ячеек: Карта · Лента · [AI] · Афиша · Друзья · Профиль.
//   Активный таб — пилюля surface-hi вокруг иконки+лейбла; AI открывает sheet.
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../features/ai/presentation/ai_sheet.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class _Tab {
  const _Tab(this.route, this.icon, this.label);
  final String route;
  final IconData icon;
  final String label;
}

const _tabs = <_Tab>[
  _Tab('/', LucideIcons.map, 'Карта'),
  _Tab('/feed', LucideIcons.layoutGrid, 'Лента'),
  _Tab('/events', LucideIcons.calendar, 'Афиша'),
  _Tab('/friends', LucideIcons.users, 'Друзья'),
  _Tab('/profile', LucideIcons.user, 'Профиль'),
];

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  bool _isActive(String location, String route) {
    if (route == '/') return location == '/';
    return location == route || location.startsWith('$route/');
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      extendBody: true,
      body: child,
      bottomNavigationBar: Padding(
        // bottom-6 (24) + safe-area-inset-bottom; left-3/right-3 (12).
        padding: EdgeInsets.fromLTRB(12, 0, 12, 24 + bottomInset),
        child: _GlassBar(
          children: [
            _NavCell(
              tab: _tabs[0],
              active: _isActive(location, _tabs[0].route),
              onTap: () => context.go(_tabs[0].route),
            ),
            _NavCell(
              tab: _tabs[1],
              active: _isActive(location, _tabs[1].route),
              onTap: () => context.go(_tabs[1].route),
            ),
            _AiCell(onTap: () => showAiSheet(context)),
            _NavCell(
              tab: _tabs[2],
              active: _isActive(location, _tabs[2].route),
              onTap: () => context.go(_tabs[2].route),
            ),
            _NavCell(
              tab: _tabs[3],
              active: _isActive(location, _tabs[3].route),
              onTap: () => context.go(_tabs[3].route),
            ),
            _NavCell(
              tab: _tabs[4],
              active: _isActive(location, _tabs[4].route),
              onTap: () => context.go(_tabs[4].route),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassBar extends StatelessWidget {
  const _GlassBar({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl), // rounded-xl = 24
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          height: 64, // h-16
          padding: const EdgeInsets.symmetric(horizontal: 6), // px-1.5
          decoration: BoxDecoration(
            color: AppColors.glassBg,
            borderRadius: BorderRadius.circular(AppRadius.xl),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadowFloat,
                blurRadius: 40,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Row(
            children: children
                .map((c) => Expanded(child: c))
                .toList(growable: false),
          ),
        ),
      ),
    );
  }
}

class _NavCell extends StatelessWidget {
  const _NavCell({required this.tab, required this.active, required this.onTap});

  final _Tab tab;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.foreground : AppColors.textMute;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            // Активный таб — пилюля surface-hi.
            color: active ? AppColors.surfaceHi : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.lg), // rounded-lg = 16
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(tab.icon, size: 22, color: color),
              const SizedBox(height: 2),
              Text(
                tab.label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Центральная AI-кнопка (порт ai-nav-button.tsx): Sparkles + 'AI', muted→primary.
class _AiCell extends StatelessWidget {
  const _AiCell({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.sparkles, size: 24, color: AppColors.primary),
          SizedBox(height: 2),
          Text(
            'AI',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
