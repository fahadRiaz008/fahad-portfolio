import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/utils/url_helper.dart';
import '../common/custom_buttons.dart';
import '../resume_modal.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.to;
    final portfolioController = PortfolioController.to;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Brand & Close
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            AppStrings.initials,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        AppStrings.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              Divider(
                height: 30,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),

              // Nav Items
              Expanded(
                child: ListView(
                  children: AppStrings.navItems.map((item) {
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 2),
                      title: Text(
                        item,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 14,
                        color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        portfolioController.scrollToSection(item);
                      },
                    );
                  }).toList(),
                ),
              ),

              // Theme Switcher & Resume
              Obx(() {
                final dark = themeController.isDarkMode;
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dark ? "Dark Theme" : "Light Theme",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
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

              const SizedBox(height: 16),

              // Resume CTA
              GradientButton(
                text: "View & Download Resume",
                icon: Icons.picture_as_pdf_rounded,
                width: double.infinity,
                onPressed: () {
                  Navigator.of(context).pop();
                  ResumeModal.show(context);
                },
              ),

              const SizedBox(height: 16),

              // Social Links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconButton(
                    icon: Icons.work_rounded,
                    tooltip: "LinkedIn",
                    onPressed: () => UrlHelper.launchCustomUrl(AppStrings.linkedinUrl),
                  ),
                  const SizedBox(width: 12),
                  SocialIconButton(
                    icon: Icons.code_rounded,
                    tooltip: "GitHub",
                    onPressed: () => UrlHelper.launchCustomUrl(AppStrings.githubUrl),
                  ),
                  const SizedBox(width: 12),
                  SocialIconButton(
                    icon: Icons.email_rounded,
                    tooltip: "Email",
                    onPressed: () => UrlHelper.sendEmail(toEmail: AppStrings.email),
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
