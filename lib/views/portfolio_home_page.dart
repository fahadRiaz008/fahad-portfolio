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
        // On Mobile: Sleek AppBar with Drawer hamburger & Theme switch
        appBar: isDesktop
            ? null
            : AppBar(
                backgroundColor: isDark
                    ? AppColors.darkBg.withAlpha(220)
                    : AppColors.lightBg.withAlpha(220),
                elevation: 0,
                centerTitle: false,
                title: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text(
                          AppStrings.initials,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      AppStrings.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ),
                  ],
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                      color: isDark ? AppColors.accentOrange : AppColors.primary,
                      size: 20,
                    ),
                    tooltip: "Toggle Theme",
                    onPressed: themeController.toggleTheme,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.picture_as_pdf_rounded,
                      color: Color(0xFFEF4444),
                      size: 20,
                    ),
                    tooltip: "Resume",
                    onPressed: () => ResumeModal.show(context),
                  ),
                  const SizedBox(width: 4),
                ],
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

                    const SizedBox(height: 30),

                    // Section 2: About Me
                    Container(
                      key: portfolioController.aboutKey,
                      child: const AboutSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 3: Skills
                    Container(
                      key: portfolioController.skillsKey,
                      child: const SkillsSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 4: Experience
                    Container(
                      key: portfolioController.experienceKey,
                      child: const ExperienceSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 5: Projects
                    Container(
                      key: portfolioController.projectsKey,
                      child: const ProjectsSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 6: Certifications
                    Container(
                      key: portfolioController.certificationsKey,
                      child: const CertificationsSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 7: Resume
                    Container(
                      key: portfolioController.resumeKey,
                      child: const ResumeSection(),
                    ),

                    const SizedBox(height: 30),

                    // Section 8: Contact
                    Container(
                      key: portfolioController.contactKey,
                      child: const ContactSection(),
                    ),

                    const SizedBox(height: 20),

                    // Footer
                    const PortfolioFooter(),

                    // Bottom padding on mobile for floating bar
                    if (isMobile) const SizedBox(height: 70),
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
