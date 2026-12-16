import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/utils/url_helper.dart';
import '../common/custom_buttons.dart';
import '../common/glass_container.dart';
import '../resume_modal.dart';

class DesktopNavbar extends StatelessWidget {
  const DesktopNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.to;
    final portfolioController = PortfolioController.to;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        return GlassContainer(
          borderRadius: 24,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          backgroundColor: isDark
              ? const Color(0xCC0E1626)
              : const Color(0xF8FFFFFF),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo / Brand
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => portfolioController.scrollToSection('Hero'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withAlpha(100),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            AppStrings.initials,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            AppStrings.name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.textPrimaryDark
                                  : AppColors.textPrimaryLight,
                            ),
                          ),
                          const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _PulseDot(),
                              SizedBox(width: 5),
                              Text(
                                "Available for work",
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accent,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Navigation Links with horizontal flexibility
              Flexible(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: AppStrings.navItems.map((item) {
                      return _NavLink(
                        title: item,
                        onTap: () => portfolioController.scrollToSection(item),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              // Right Actions: Social Icons + Theme Switcher + Resume Button
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SocialIconButton(
                    icon: Icons.work_rounded,
                    tooltip: "LinkedIn Profile",
                    size: 34,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.linkedinUrl),
                  ),
                  const SizedBox(width: 6),
                  SocialIconButton(
                    icon: Icons.code_rounded,
                    tooltip: "GitHub Repository",
                    size: 34,
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(AppStrings.githubUrl),
                  ),
                  const SizedBox(width: 6),

                  // Theme Toggle
                  Obx(() {
                    final dark = themeController.isDarkMode;
                    return Tooltip(
                      message: dark
                          ? "Switch to Light Mode"
                          : "Switch to Dark Mode",
                      child: IconButton(
                        iconSize: 20,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: themeController.toggleTheme,
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, anim) =>
                              RotationTransition(
                                turns: anim,
                                child: FadeTransition(
                                  opacity: anim,
                                  child: child,
                                ),
                              ),
                          child: Icon(
                            dark
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            key: ValueKey<bool>(dark),
                            color: dark
                                ? AppColors.accentOrange
                                : AppColors.primary,
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(width: 8),

                  // Download Resume CTA Button
                  GradientButton(
                    text: "Resume",
                    icon: Icons.picture_as_pdf_rounded,
                    height: 38,
                    onPressed: () => ResumeModal.show(context),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NavLink extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const _NavLink({required this.title, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final portfolioController = PortfolioController.to;

    return Obx(() {
      final isActive =
          portfolioController.activeSection.value.toLowerCase() ==
          widget.title.toLowerCase();

      return MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primary.withAlpha(isDark ? 55 : 28)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isActive
                    ? AppColors.primary.withAlpha(isDark ? 130 : 90)
                    : Colors.transparent,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: (isActive || _isHovered)
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: (isActive || _isHovered)
                        ? (isDark
                              ? AppColors.primaryLight
                              : AppColors.primaryDark)
                        : (isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight),
                  ),
                ),
                const SizedBox(height: 3),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: 2.5,
                  width: (isActive || _isHovered) ? 18 : 0,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.primaryLight
                        : AppColors.primaryDark,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

/// Small pulsing green dot signalling availability for work.
class _PulseDot extends StatefulWidget {
  const _PulseDot();

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accent,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withAlpha((90 + 90 * t).round()),
                blurRadius: 4 + 5 * t,
                spreadRadius: 1 + 2 * t,
              ),
            ],
          ),
        );
      },
    );
  }
}
