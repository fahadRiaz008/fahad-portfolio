import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive_layout.dart';

class SectionHeader extends StatelessWidget {
  final String badge;
  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool isCentered;

  const SectionHeader({
    super.key,
    required this.badge,
    required this.title,
    this.subtitle,
    this.icon,
    this.isCentered = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveLayout.isMobile(context);

    final alignStart = isMobile || !isCentered;
    return Column(
      crossAxisAlignment: alignStart
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primary.withAlpha(35)
                : const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isDark
                  ? AppColors.primary.withAlpha(80)
                  : const Color(0xFFC7D2FE),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 13,
                  color: isDark
                      ? AppColors.primaryLight
                      : AppColors.primaryDark,
                ),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  badge.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.primaryLight
                        : AppColors.primaryDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Gradient Title
        ShaderMask(
          shaderCallback: (bounds) =>
              (isDark
                      ? AppColors.primaryGradient
                      : const LinearGradient(
                          colors: [Color(0xFF312E81), Color(0xFF0369A1)],
                        ))
                  .createShader(bounds),
          child: Text(
            title,
            textAlign: alignStart ? TextAlign.start : TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 27 : 38,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Gradient underline accent
        Container(
          width: 72,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(4),
          ),
        ),

        // Subtitle
        if (subtitle != null && !isMobile) ...[
          const SizedBox(height: 12),
          Container(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              textAlign: alignStart ? TextAlign.start : TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 14 : 16,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
                height: 1.6,
              ),
            ),
          ),
        ],
        SizedBox(height: isMobile ? 20 : 36),
      ],
    );
  }
}
