// lib/core/widgets/brand/points_badge.dart
//
// Порт ../frontend/src/components/brand/points-badge.tsx.
// Пилюля h-7 px-3 (md): Sparkles size-3.5.
//   soft (default): bg-primary/15, text-primary.
//   gradient: bg-primary, text-primary-foreground, shadow-glow-accent-center.
// animateChange — короткий scale-pulse при росте поинтов (как в вебе).
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';

/// Вариант пилюли (web-проп `variant`, default "soft").
enum PointsBadgeVariant { soft, gradient }

String _formatPoints(int n) {
  if (n >= 1000) {
    final k = (n / 1000).toStringAsFixed(1).replaceAll(RegExp(r'\.0$'), '');
    return '${k}K';
  }
  return n.toString();
}

class PointsBadge extends StatefulWidget {
  const PointsBadge({
    super.key,
    required this.points,
    this.variant = PointsBadgeVariant.soft,
    this.animateChange = false,
  });

  final int points;
  final PointsBadgeVariant variant;
  final bool animateChange;

  @override
  State<PointsBadge> createState() => _PointsBadgeState();
}

class _PointsBadgeState extends State<PointsBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    // 0→0.4→1: scale 1→1.18→1 (points-badge-pulse keyframes).
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1, end: 1.18), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.18, end: 1), weight: 60),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void didUpdateWidget(PointsBadge old) {
    super.didUpdateWidget(old);
    if (widget.animateChange && widget.points > old.points) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isGradient = widget.variant == PointsBadgeVariant.gradient;
    // gradient: bg-primary, text-primary-foreground, shadow-glow-accent-center
    // (box-shadow 0 0 40px primary/0.45). soft: bg-primary/15, text-primary.
    final fg = isGradient ? AppColors.primaryForeground : AppColors.primary;

    final badge = Container(
      height: 28, // h-7
      padding: const EdgeInsets.symmetric(horizontal: 12), // px-3
      decoration: BoxDecoration(
        color: isGradient
            ? AppColors.primary
            : AppColors.primary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.full),
        boxShadow: isGradient
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  blurRadius: 40,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.sparkles, size: 14, color: fg),
          const SizedBox(width: 6), // gap-1.5
          Text(
            _formatPoints(widget.points),
            style: TextStyle(
              color: fg,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );

    if (!widget.animateChange) return badge;
    return ScaleTransition(scale: _scale, child: badge);
  }
}
