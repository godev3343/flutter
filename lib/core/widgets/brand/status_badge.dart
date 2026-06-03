// lib/core/widgets/brand/status_badge.dart
//
// Порт ../frontend/src/components/brand/status-badge.tsx.
// Пять уровней по карме, каждый со своей иконкой/цветом:
//   guest → muted, explorer → cyan, navigator → lime, insider → amber, legend → solid+glow.
// md: h-7 px-3 text-sm, иконка size-3.5 (14), gap-1.5.
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../../features/auth/data/auth_models.dart';

class _Visual {
  const _Visual({
    required this.icon,
    required this.bg,
    required this.fg,
    this.border,
    this.glow = false,
  });

  final IconData icon;
  final Color bg;
  final Color fg;
  final Color? border;
  final bool glow;
}

_Visual _visualFor(StatusCode code) {
  switch (code) {
    case StatusCode.guest:
      return _Visual(
        icon: LucideIcons.footprints,
        bg: AppColors.muted.withValues(alpha: 0.40),
        fg: AppColors.mutedForeground,
        border: AppColors.border,
      );
    case StatusCode.explorer:
      return _Visual(
        icon: LucideIcons.compass,
        bg: AppColors.statusExplorer.withValues(alpha: 0.18),
        fg: AppColors.statusExplorer,
        border: AppColors.statusExplorer.withValues(alpha: 0.30),
      );
    case StatusCode.navigator:
      return _Visual(
        icon: LucideIcons.mapPinned,
        bg: AppColors.primary.withValues(alpha: 0.15),
        fg: AppColors.primary,
        border: AppColors.primary.withValues(alpha: 0.30),
      );
    case StatusCode.insider:
      return _Visual(
        icon: LucideIcons.sparkle,
        bg: AppColors.statusInsider.withValues(alpha: 0.20),
        fg: AppColors.statusInsider,
        border: AppColors.statusInsider.withValues(alpha: 0.30),
      );
    case StatusCode.legend:
      return _Visual(
        icon: LucideIcons.crown,
        bg: AppColors.primary,
        fg: AppColors.primaryForeground,
        glow: true,
      );
  }
}

enum StatusBadgeSize { sm, md }

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.status,
    this.size = StatusBadgeSize.md,
    this.iconOnly = false,
  });

  final UserStatus status;

  /// sm: h-6 px-2 text-xs, иконка size-3 (12).
  /// md: h-7 px-3 text-sm, иконка size-3.5 (14).
  final StatusBadgeSize size;

  /// Только иконка, без подписи (w-6/w-7 justify-center px-0).
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final v = _visualFor(status.code);
    final sm = size == StatusBadgeSize.sm;
    final height = sm ? 24.0 : 28.0; // h-6 / h-7
    final iconSize = sm ? 12.0 : 14.0; // size-3 / size-3.5
    final fontSize = sm ? 12.0 : 14.0; // text-xs / text-sm
    final hPad = iconOnly ? 0.0 : (sm ? 8.0 : 12.0); // px-2 / px-3, px-0 если icon-only

    return Container(
      height: height,
      width: iconOnly ? height : null, // w-6 / w-7
      padding: EdgeInsets.symmetric(horizontal: hPad),
      alignment: iconOnly ? Alignment.center : null,
      decoration: BoxDecoration(
        color: v.bg,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: v.border != null ? Border.all(color: v.border!) : null,
        boxShadow: v.glow
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  blurRadius: 24,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(v.icon, size: iconSize, color: v.fg),
          if (!iconOnly) ...[
            SizedBox(width: sm ? 4 : 6), // gap-1.5
            Text(
              status.name,
              style: TextStyle(
                color: v.fg,
                fontWeight: FontWeight.w600,
                fontSize: fontSize,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
