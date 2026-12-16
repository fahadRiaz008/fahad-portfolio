import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/portfolio_controller.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../core/theme/theme_controller.dart';
import '../core/utils/responsive_layout.dart';
import '../sections/about/about_section.dart';
import '../sections/certifications/certifications_section.dart';
import '../sections/contact/contact_section.dart';
import '../sections/contact/footer.dart';
import '../sections/experience/experience_section.dart';
import '../sections/hero/hero_section.dart';
import '../sections/projects/projects_section.dart';
import '../sections/resume/resume_section.dart';
import '../sections/skills/skills_section.dart';
import '../widgets/animations/particle_background.dart';
import '../widgets/common/brand_mark.dart';
import '../widgets/common/glass_container.dart';
import '../widgets/navigation/desktop_navbar.dart';
import '../widgets/navigation/mobile_bottom_bar.dart';
import '../widgets/navigation/mobile_drawer.dart';
import '../widgets/navigation/scroll_progress_bar.dart';
import '../widgets/resume_modal.dart';

class PortfolioHomePage extends StatelessWidget {
  const PortfolioHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolioController = Get.put(PortfolioController());
    final themeController = ThemeController.to;
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return Obx(() {
      final isDark = themeController.isDarkMode;

      return Scaffold(
        backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
        drawer: isDesktop ? null : const MobileDrawer(),
        // On Mobile: Sleek Frosted Glass AppBar with Drawer hamburger & Theme switch
        appBar: isDesktop
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(78),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                    child: GlassContainer(
                      borderRadius: 22,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      backgroundColor: isDark
                          ? const Color(0xE60E1626)
                          : const Color(0xF6FFFFFF),
                      child: Row(
                        children: [
                          Builder(
                            builder: (context) => IconButton(
                              icon: Icon(
                                Icons.menu_rounded,
                                size: 21,
                                color: isDark
                                    ? AppColors.textPrimaryDark
                                    : AppColors.textPrimaryLight,
                              ),
                              tooltip: "Menu",
                              constraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                              padding: EdgeInsets.zero,
                              onPressed: () =>
                                  Scaffold.of(context).openDrawer(),
                            ),
                          ),
                          const BrandMark(size: 27),
                          const SizedBox(width: 9),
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
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                    color: isDark
                                        ? AppColors.textPrimaryDark
                                        : AppColors.textPrimaryLight,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.accent,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Flexible(
                                      child: Text(
                                        "Available for work",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.accent,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              isDark
                                  ? Icons.light_mode_rounded
                                  : Icons.dark_mode_rounded,
                              color: isDark
                                  ? AppColors.accentOrange
                                  : AppColors.primary,
                              size: 20,
                            ),
                            tooltip: "Toggle Theme",
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: themeController.toggleTheme,
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.picture_as_pdf_rounded,
                              color: Color(0xFFEF4444),
                              size: 20,
                            ),
                            tooltip: "Resume",
                            constraints: const BoxConstraints(
                              minWidth: 36,
                              minHeight: 36,
                            ),
                            padding: EdgeInsets.zero,
                            onPressed: () => ResumeModal.show(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
        bottomNavigationBar: isMobile ? const MobileBottomBar() : null,
        body: ParticleBackground(
          isDark: isDark,
          child: Stack(
            children: [
              // Scrollable content
              SingleChildScrollView(
                controller: portfolioController.scrollController,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Space for top navbar on desktop
                    if (isDesktop) const SizedBox(height: 80),

                    // Section 1: Hero
                    Container(
                      key: portfolioController.heroKey,
                      child: const HeroSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 2: About Me
                    Container(
                      key: portfolioController.aboutKey,
                      child: const AboutSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 3: Skills
                    Container(
                      key: portfolioController.skillsKey,
                      child: const SkillsSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 4: Experience
                    Container(
                      key: portfolioController.experienceKey,
                      child: const ExperienceSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 5: Projects
                    Container(
                      key: portfolioController.projectsKey,
                      child: const ProjectsSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 6: Certifications
                    Container(
                      key: portfolioController.certificationsKey,
                      child: const CertificationsSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 7: Resume
                    Container(
                      key: portfolioController.resumeKey,
                      child: const ResumeSection(),
                    ),

                    SizedBox(height: isMobile ? 12 : 30),

                    // Section 8: Contact
                    Container(
                      key: portfolioController.contactKey,
                      child: const ContactSection(),
                    ),

                    SizedBox(height: isMobile ? 16 : 20),

                    // Footer
                    const PortfolioFooter(),

                    // Bottom padding on mobile for floating bar
                    if (isMobile) const SizedBox(height: 80),
                  ],
                ),
              ),

              // Fixed Top Scroll Progress Bar
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ScrollProgressBar(),
              ),

              // Fixed Desktop Sticky Frosted Navbar
              if (isDesktop)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: DesktopNavbar(),
                ),
            ],
          ),
        ),
      );
    });
  }
}
