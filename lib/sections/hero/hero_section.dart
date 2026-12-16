import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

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
    final screenWidth = MediaQuery.of(context).size.width;

    final avatarSize = isDesktop
        ? 370.0
        : (isMobile ? (screenWidth * 0.52).clamp(185.0, 215.0) : 320.0);

    return Container(
      constraints: BoxConstraints(
        minHeight: isDesktop ? 700 : (isMobile ? 500 : 560),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 36,
        vertical: isMobile ? 18 : 54,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Soft aurora glow behind the hero (Dribbble-style spatial lighting)
          Positioned(
            top: -120,
            left: -80,
            child: _GlowBlob(
              color: AppColors.primary,
              size: isMobile ? 260 : 420,
            ),
          ),
          Positioned(
            bottom: -140,
            right: -60,
            child: _GlowBlob(
              color: AppColors.secondary,
              size: isMobile ? 240 : 380,
            ),
          ),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Left Column: Text & CTAs
                        Expanded(
                          flex: 6,
                          child:
                              _buildHeroContent(
                                    context,
                                    isDark,
                                    isMobile,
                                    portfolioController,
                                  )
                                  .animate()
                                  .fadeIn(duration: 600.ms)
                                  .slideY(
                                    begin: 0.06,
                                    end: 0,
                                    duration: 600.ms,
                                    curve: Curves.easeOut,
                                  ),
                        ),
                        const SizedBox(width: 48),
                        // Right Column: Animated Avatar with Fahad's Photo
                        Expanded(
                          flex: 5,
                          child: Center(child: HeroAvatar(size: avatarSize))
                              .animate()
                              .fadeIn(duration: 700.ms, delay: 150.ms)
                              .scale(
                                begin: const Offset(0.94, 0.94),
                                end: const Offset(1, 1),
                                duration: 700.ms,
                                curve: Curves.easeOut,
                              ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        HeroAvatar(size: avatarSize)
                            .animate()
                            .fadeIn(duration: 600.ms)
                            .scale(
                              begin: const Offset(0.94, 0.94),
                              end: const Offset(1, 1),
                              duration: 600.ms,
                              curve: Curves.easeOut,
                            ),
                        SizedBox(height: isMobile ? 24 : 36),
                        _buildHeroContent(
                          context,
                          isDark,
                          isMobile,
                          portfolioController,
                        ),
                      ],
                    ),
            ),
          ),
        ],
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Greeting & Role Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 16,
            vertical: isMobile ? 6 : 8,
          ),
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
              Icon(
                Icons.waving_hand_rounded,
                size: isMobile ? 13 : 14,
                color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  "SOFTWARE ENGINEER  •  FLUTTER DEVELOPER",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.primaryLight
                        : AppColors.primaryDark,
                    fontSize: isMobile ? 10.5 : 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: isMobile ? 0.8 : 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: isMobile ? 14 : 18),

        // Big Name Header
        ShaderMask(
          shaderCallback: (bounds) =>
              (isDark
                      ? const LinearGradient(
                          colors: [
                            Colors.white,
                            Color(0xFFE2E8F0),
                            Color(0xFF94A3B8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : const LinearGradient(
                          colors: [Color(0xFF0F172A), Color(0xFF334155)],
                        ))
                  .createShader(bounds),
          child: Text(
            AppStrings.name,
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: isMobile ? 42 : 60,
              fontWeight: FontWeight.w900,
              letterSpacing: isMobile ? -1.0 : -1.5,
              height: 1.1,
              color: Colors.white,
            ),
          ),
        ),

        SizedBox(height: isMobile ? 8 : 12),

        // Prominent High-Visibility Title: Software Engineer & Flutter Developer
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.primaryGradient.createShader(bounds),
          child: Text(
            "Software Engineer & Flutter Developer",
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: isMobile ? 19 : 30,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              height: 1.2,
              color: Colors.white,
            ),
          ),
        ),

        SizedBox(height: isMobile ? 10 : 14),

        // Dynamic Typewriter Subtitle
        if (isMobile)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Specialized in",
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 4),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.cyanEmeraldGradient.createShader(bounds),
                child: const TypewriterText(
                  texts: [
                    "Cross-Platform Mobile Apps",
                    "Supabase Backend & Security",
                    "School & Inventory Systems",
                    "GetX State Management",
                    "Full-Cycle App Delivery",
                  ],
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Specialized in ",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              Flexible(
                child: ShaderMask(
                  shaderCallback: (bounds) =>
                      AppColors.cyanEmeraldGradient.createShader(bounds),
                  child: const TypewriterText(
                    texts: [
                      "Cross-Platform Mobile Apps",
                      "Supabase Backend & Security",
                      "School & Inventory Systems",
                      "GetX State Management",
                      "Full-Cycle App Delivery",
                    ],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

        SizedBox(height: isMobile ? 14 : 18),

        // Hero Summary Pitch
        Text(
          isMobile
              ? "Flutter developer building live mobile & web systems with Supabase and Firebase — including Phintech, a complete school LMS."
              : AppStrings.heroSummary,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 13.5 : 16,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
            height: 1.55,
          ),
        ),

        SizedBox(height: isMobile ? 22 : 30),

        // CTAs: "Download Resume" & "View Projects"
        if (isMobile)
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  text: "Resume",
                  icon: Icons.file_download_rounded,
                  height: 50,
                  onPressed: () => UrlHelper.downloadResume(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GlassOutlineButton(
                  text: "Projects",
                  icon: Icons.arrow_forward_rounded,
                  height: 50,
                  onPressed: () =>
                      portfolioController.scrollToSection('Projects'),
                ),
              ),
            ],
          )
        else
          Wrap(
            spacing: 16,
            runSpacing: 14,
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
                onPressed: () =>
                    portfolioController.scrollToSection('Projects'),
              ),
            ],
          ),

        SizedBox(height: isMobile ? 18 : 26),

        // Location & Quick Contact Badges
        Wrap(
          spacing: isMobile ? 12 : 16,
          runSpacing: 8,
          alignment: WrapAlignment.start,
          children: [
            _buildBadge(
              icon: Icons.location_on_rounded,
              label: AppStrings.location,
              isDark: isDark,
              isMobile: isMobile,
            ),
            _buildBadge(
              icon: Icons.email_rounded,
              label: AppStrings.email,
              isDark: isDark,
              isMobile: isMobile,
            ),
            if (!isMobile)
              _buildBadge(
                icon: Icons.phone_rounded,
                label: AppStrings.phone,
                isDark: isDark,
                isMobile: isMobile,
              ),
          ],
        ),

        SizedBox(height: isMobile ? 16 : 22),

        // Core stack chips
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.start,
          children: const [
            _TechChip(label: "Flutter"),
            _TechChip(label: "Dart"),
            _TechChip(label: "Supabase"),
            _TechChip(label: "Firebase"),
            _TechChip(label: "GetX"),
            _TechChip(label: "REST APIs"),
          ],
        ),
      ],
    );
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required bool isDark,
    required bool isMobile,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 10 : 12,
        vertical: isMobile ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCard.withAlpha(160)
            : Colors.white.withAlpha(200),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: isMobile ? 12 : 14, color: AppColors.secondary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: isMobile ? 11.5 : 12.5,
                color: isDark
                    ? AppColors.textMutedDark
                    : AppColors.textMutedLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft radial aurora glow used behind the hero.
class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color.withAlpha(isDark ? 70 : 45), color.withAlpha(0)],
          ),
        ),
      ),
    );
  }
}

/// Small gradient-bordered chip naming a core technology.
class _TechChip extends StatelessWidget {
  final String label;
  const _TechChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withAlpha(isDark ? 45 : 22),
            AppColors.secondary.withAlpha(isDark ? 45 : 22),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withAlpha(isDark ? 110 : 70),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: isDark ? AppColors.textPrimaryDark : AppColors.primaryDark,
        ),
      ),
    );
  }
}
