import 'package:flutter/material.dart';
import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive_layout.dart';
import '../../widgets/animations/typewriter_text.dart';
import '../../widgets/common/custom_buttons.dart';
import '../../core/utils/url_helper.dart';
import 'hero_avatar.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final portfolioController = PortfolioController.to;

    return Container(
      constraints: BoxConstraints(
        minHeight: isDesktop ? 700 : 560,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 36,
        vertical: isMobile ? 36 : 54,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left Column: Text & CTAs
                    Expanded(
                      flex: 6,
                      child: _buildHeroContent(context, isDark, isMobile, portfolioController),
                    ),
                    const SizedBox(width: 48),
                    // Right Column: Animated Avatar with Fahad's Photo
                    const Expanded(
                      flex: 5,
                      child: Center(
                        child: HeroAvatar(size: 370),
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    HeroAvatar(size: isMobile ? 270 : 330),
                    const SizedBox(height: 36),
                    _buildHeroContent(context, isDark, isMobile, portfolioController),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildHeroContent(
    BuildContext context,
    bool isDark,
    bool isMobile,
    PortfolioController portfolioController,
  ) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Greeting & Role Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isDark ? AppColors.primary.withAlpha(35) : const Color(0xFFEEF2FF),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isDark ? AppColors.primary.withAlpha(80) : const Color(0xFFC7D2FE),
              width: 1.2,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.waving_hand_rounded,
                size: 14,
                color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
              ),
              const SizedBox(width: 8),
              Text(
                "SOFTWARE ENGINEER  •  FLUTTER DEVELOPER",
                style: TextStyle(
                  color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // Big Name Header
        ShaderMask(
          shaderCallback: (bounds) => (isDark
                  ? const LinearGradient(
                      colors: [Colors.white, Color(0xFFE2E8F0), Color(0xFF94A3B8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF0F172A), Color(0xFF334155)],
                    ))
              .createShader(bounds),
          child: Text(
            AppStrings.name,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: TextStyle(
              fontSize: isMobile ? 40 : 60,
              fontWeight: FontWeight.w900,
              letterSpacing: -1.5,
              height: 1.08,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Prominent High-Visibility Title: Software Engineer & Flutter Developer
        ShaderMask(
          shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
          child: Text(
            "Software Engineer & Flutter Developer",
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
            style: TextStyle(
              fontSize: isMobile ? 22 : 30,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              height: 1.2,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 14),

        // Dynamic Typewriter Subtitle
        Row(
          mainAxisAlignment:
              isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Text(
              "Specialized in ",
              style: TextStyle(
                fontSize: isMobile ? 16 : 20,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
            Flexible(
              child: ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.cyanEmeraldGradient.createShader(bounds),
                child: TypewriterText(
                  texts: const [
                    "Cross-Platform Mobile Apps",
                    "Firebase Cloud Integration",
                    "60fps Fluid UI/UX Architecture",
                    "GetX State Management",
                    "Full-Cycle App Delivery",
                  ],
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // Hero Summary Pitch
        Text(
          AppStrings.heroSummary,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 16,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            height: 1.6,
          ),
        ),

        const SizedBox(height: 30),

        // CTAs: "Download Resume" & "View Projects"
        Wrap(
          spacing: 16,
          runSpacing: 14,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            GradientButton(
              text: "Download Resume",
              icon: Icons.file_download_rounded,
              height: 48,
              onPressed: () => UrlHelper.downloadResume(),
            ),
            GlassOutlineButton(
              text: "View Projects",
              icon: Icons.arrow_forward_rounded,
              height: 48,
              onPressed: () => portfolioController.scrollToSection('Projects'),
            ),
          ],
        ),

        const SizedBox(height: 26),

        // Location & Quick Contact Badges
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _buildBadge(
              icon: Icons.location_on_rounded,
              label: AppStrings.location,
              isDark: isDark,
            ),
            _buildBadge(
              icon: Icons.email_rounded,
              label: AppStrings.email,
              isDark: isDark,
            ),
            _buildBadge(
              icon: Icons.phone_rounded,
              label: AppStrings.phone,
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: AppColors.secondary,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
