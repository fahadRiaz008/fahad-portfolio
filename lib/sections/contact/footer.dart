import 'package:flutter/material.dart';
import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive_layout.dart';
import '../../core/utils/url_helper.dart';
import '../../widgets/common/brand_mark.dart';
import '../../widgets/common/custom_buttons.dart';

class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final portfolioController = PortfolioController.to;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 36,
        vertical: isMobile ? 24 : 36,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF05080E) : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1.2,
          ),
        ),
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              // Top Brand & Tagline Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        BrandMark(size: isMobile ? 28 : 32),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isMobile ? 14.5 : 16,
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
                                style: TextStyle(
                                  fontSize: isMobile ? 10.5 : 11.5,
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

                  // Back to Top Button
                  Tooltip(
                    message: "Back to top",
                    child: InkWell(
                      onTap: () => portfolioController.scrollToSection('Hero'),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 14,
                          vertical: isMobile ? 6 : 8,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkCard
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              isMobile ? "Top" : "Back to Top",
                              style: TextStyle(
                                fontSize: isMobile ? 11 : 12,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_upward_rounded,
                              size: isMobile ? 12 : 14,
                              color: isDark
                                  ? AppColors.primaryLight
                                  : AppColors.primaryDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: isMobile ? 16 : 24),
              Divider(
                height: 1,
                thickness: 1,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
              SizedBox(height: isMobile ? 16 : 24),

              // Positioning Tagline
              Text(
                "“${AppStrings.footerTagline}”",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 12.5 : 14.5,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),

              SizedBox(height: isMobile ? 14 : 20),

              // Social Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconButton(
                    icon: Icons.work_rounded,
                    tooltip: "LinkedIn",
                    size: isMobile ? 34 : 38,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.linkedinUrl),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.code_rounded,
                    tooltip: "GitHub",
                    size: isMobile ? 34 : 38,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.githubUrl),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.email_rounded,
                    tooltip: "Email",
                    size: isMobile ? 34 : 38,
                    onPressed: () =>
                        UrlHelper.sendEmail(toEmail: AppStrings.email),
                  ),
                  const SizedBox(width: 10),
                  SocialIconButton(
                    icon: Icons.phone_rounded,
                    tooltip: "Call",
                    size: isMobile ? 34 : 38,
                    onPressed: () => UrlHelper.makePhoneCall(AppStrings.phone),
                  ),
                ],
              ),

              SizedBox(height: isMobile ? 16 : 24),

              // Copyright
              Text(
                "© ${DateTime.now().year} ${AppStrings.name}. Engineered with Flutter & GetX.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 11 : 12,
                  color: isDark
                      ? AppColors.textMutedDark
                      : AppColors.textMutedLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
