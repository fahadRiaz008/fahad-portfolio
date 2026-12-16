import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/utils/url_helper.dart';
import '../common/brand_mark.dart';
import '../common/custom_buttons.dart';
import '../resume_modal.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  IconData _getNavIcon(String item) {
    switch (item) {
      case 'Home':
        return Icons.home_rounded;
      case 'About':
        return Icons.person_rounded;
      case 'Skills':
        return Icons.bolt_rounded;
      case 'Experience':
        return Icons.timeline_rounded;
      case 'Projects':
        return Icons.code_rounded;
      case 'Certifications':
        return Icons.verified_rounded;
      case 'Resume':
        return Icons.description_rounded;
      case 'Contact':
        return Icons.mark_email_read_rounded;
      default:
        return Icons.circle_outlined;
    }
  }

  Color _getNavColor(String item) {
    switch (item) {
      case 'Home':
        return AppColors.primary;
      case 'About':
        return AppColors.secondary;
      case 'Skills':
        return AppColors.accent;
      case 'Experience':
        return AppColors.accentPurple;
      case 'Projects':
        return AppColors.primary;
      case 'Certifications':
        return AppColors.accent;
      case 'Resume':
        return const Color(0xFFEF4444);
      case 'Contact':
        return AppColors.secondary;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.to;
    final portfolioController = PortfolioController.to;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Brand & Close
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const BrandMark(size: 30),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppStrings.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.textPrimaryLight,
                                ),
                              ),
                              Text(
                                AppStrings.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              Divider(
                height: 24,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),

              // Nav Items
              Expanded(
                child: Obx(() {
                  final activeSection = portfolioController.activeSection.value;

                  return ListView(
                    children: AppStrings.navItems.map((item) {
                      final isSelected =
                          activeSection.toLowerCase() == item.toLowerCase();
                      final color = _getNavColor(item);
                      final icon = _getNavIcon(item);

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2.5),
                        child: Material(
                          color: isSelected
                              ? color.withAlpha(isDark ? 30 : 15)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              Navigator.of(context).pop();
                              portfolioController.scrollToSection(item);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: isSelected
                                    ? Border.all(color: color.withAlpha(60))
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    icon,
                                    size: 18,
                                    color: isSelected
                                        ? color
                                        : (isDark
                                              ? AppColors.textSecondaryDark
                                              : AppColors.textSecondaryLight),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      item,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? color
                                            : (isDark
                                                  ? AppColors.textPrimaryDark
                                                  : AppColors.textPrimaryLight),
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 12,
                                    color: isSelected
                                        ? color
                                        : (isDark
                                              ? AppColors.textMutedDark
                                              : AppColors.textMutedLight),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                }),
              ),

              // Theme Switcher
              Obx(() {
                final dark = themeController.isDarkMode;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark
                          ? AppColors.darkBorder
                          : AppColors.lightBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              dark
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              size: 18,
                              color: dark
                                  ? AppColors.accentOrange
                                  : AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                dark ? "Dark Theme" : "Light Theme",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? AppColors.textPrimaryDark
                                      : AppColors.textPrimaryLight,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: dark,
                        activeThumbColor: AppColors.primary,
                        onChanged: (_) => themeController.toggleTheme(),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 12),

              // Resume CTA
              GradientButton(
                text: "View & Download Resume",
                icon: Icons.picture_as_pdf_rounded,
                width: double.infinity,
                height: 44,
                onPressed: () {
                  Navigator.of(context).pop();
                  ResumeModal.show(context);
                },
              ),

              const SizedBox(height: 14),

              // Social Links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconButton(
                    icon: Icons.work_rounded,
                    tooltip: "LinkedIn",
                    size: 34,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.linkedinUrl),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.code_rounded,
                    tooltip: "GitHub",
                    size: 34,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.githubUrl),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.email_rounded,
                    tooltip: "Email",
                    size: 34,
                    onPressed: () =>
                        UrlHelper.sendEmail(toEmail: AppStrings.email),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.phone_rounded,
                    tooltip: "Call",
                    size: 34,
                    onPressed: () => UrlHelper.makePhoneCall(AppStrings.phone),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
