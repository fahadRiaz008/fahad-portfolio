import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../common/glass_container.dart';
import '../resume_modal.dart';

class MobileBottomBar extends StatelessWidget {
  const MobileBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolioController = PortfolioController.to;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final navTabs = [
      {
        'label': 'Home',
        'icon': Icons.home_rounded,
        'section': 'Hero',
        'color': AppColors.primary,
      },
      {
        'label': 'Skills',
        'icon': Icons.bolt_rounded,
        'section': 'Skills',
        'color': AppColors.accent,
      },
      {
        'label': 'Projects',
        'icon': Icons.code_rounded,
        'section': 'Projects',
        'color': AppColors.primary,
      },
      {
        'label': 'Resume',
        'icon': Icons.description_rounded,
        'section': 'Resume',
        'color': const Color(0xFFEF4444),
      },
      {
        'label': 'Hire Me',
        'icon': Icons.send_rounded,
        'section': 'Contact',
        'color': AppColors.secondary,
      },
    ];

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: GlassContainer(
          borderRadius: 26,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          backgroundColor: isDark
              ? const Color(0xE60E1626)
              : const Color(0xF6FFFFFF),
          child: Obx(() {
            final activeSection = portfolioController.activeSection.value
                .toLowerCase();

            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: navTabs.map((tab) {
                final label = tab['label'] as String;
                final icon = tab['icon'] as IconData;
                final section = tab['section'] as String;
                final color = tab['color'] as Color;
                final isSpecialHire = label == 'Hire Me';
                final isResume = label == 'Resume';
                final isSelected = activeSection == section.toLowerCase();

                if (isSpecialHire) {
                  return Expanded(
                    child: InkWell(
                      onTap: () =>
                          portfolioController.scrollToSection('Contact'),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withAlpha(90),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(icon, size: 13, color: Colors.white),
                              const SizedBox(width: 4),
                              const Text(
                                "Hire",
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }

                return Expanded(
                  child: InkWell(
                    onTap: () {
                      if (isResume) {
                        ResumeModal.show(context);
                      } else {
                        portfolioController.scrollToSection(section);
                      }
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? color.withAlpha(isDark ? 35 : 20)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            icon,
                            size: 18,
                            color: isSelected
                                ? color
                                : (isDark
                                      ? AppColors.textMutedDark
                                      : AppColors.textMutedLight),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? color
                                  : (isDark
                                        ? AppColors.textMutedDark
                                        : AppColors.textMutedLight),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ),
      ),
    );
  }
}
