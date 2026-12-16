import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/portfolio_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../core/utils/url_helper.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/mobile_carousel.dart';
import '../../widgets/common/section_header.dart';
import 'project_detail_modal.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isTablet = ResponsiveLayout.isTablet(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final portfolioController = PortfolioController.to;

    final categories = ["All", "Full-Stack", "Mobile", "Web"];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 36,
        vertical: isMobile ? 20 : 48,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionHeader(
                badge: "Featured Projects",
                title: "Software & Mobile Engineering Showcase",
                subtitle:
                    "Explore live Flutter systems and mobile applications — Supabase and Firebase backends, deployed on the web and Android, built with measurable impact.",
                icon: Icons.code_rounded,
              ),

              // Filter Chips
              Obx(() {
                final currentFilter =
                    portfolioController.selectedProjectCategory.value;

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: categories.map((cat) {
                      final isSelected = currentFilter == cat;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          selected: isSelected,
                          onSelected: (_) =>
                              portfolioController.setProjectCategory(cat),
                          showCheckmark: false,
                          label: Text(
                            cat,
                            style: TextStyle(
                              fontSize: isMobile ? 12 : 13,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : (isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight),
                            ),
                          ),
                          selectedColor: AppColors.primary,
                          backgroundColor: isDark
                              ? AppColors.darkCard
                              : AppColors.lightCard,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.primary
                                  : (isDark
                                        ? AppColors.darkBorder
                                        : AppColors.lightBorder),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),

              SizedBox(height: isMobile ? 24 : 36),

              // Project Cards Grid
              Obx(() {
                final filter =
                    portfolioController.selectedProjectCategory.value;
                final allProjects = PortfolioData.projects;

                final filteredProjects = allProjects.where((p) {
                  if (filter == "All") return true;
                  if (filter == "Full-Stack") {
                    return p.techStack.contains("Flutter") &&
                        p.techStack.any(
                          (t) =>
                              t.contains("Firebase") || t.contains("Supabase"),
                        );
                  }
                  if (filter == "Mobile") {
                    return p.techStack.contains("Flutter");
                  }
                  if (filter == "Web") {
                    return p.liveUrl != null ||
                        p.techStack.contains("HTML5") ||
                        p.techStack.contains("go_router");
                  }
                  return true;
                }).toList();

                if (isMobile) {
                  return MobileCarousel(
                    key: ValueKey(filter),
                    count: filteredProjects.length,
                    height: 400,
                    colorAt: (i) => filteredProjects[i].accentColor,
                    builder: (context, i) => _ProjectCard(
                      project: filteredProjects[i],
                      isDark: isDark,
                      isMobile: true,
                      onTap: () =>
                          ProjectDetailModal.show(context, filteredProjects[i]),
                    ),
                  );
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);
                    double spacing = isMobile ? 14 : 20;
                    double itemWidth =
                        (constraints.maxWidth -
                            (spacing * (crossAxisCount - 1))) /
                        crossAxisCount;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: filteredProjects.map((project) {
                        return SizedBox(
                          width: itemWidth,
                          child: _ProjectCard(
                            project: project,
                            isDark: isDark,
                            isMobile: isMobile,
                            onTap: () =>
                                ProjectDetailModal.show(context, project),
                          ),
                        );
                      }).toList(),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectItem project;
  final bool isDark;
  final bool isMobile;
  final VoidCallback onTap;

  const _ProjectCard({
    required this.project,
    required this.isDark,
    required this.isMobile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TiltCard(
      onTap: onTap,
      child: GlassContainer(
        padding: EdgeInsets.all(isMobile ? 16 : 22),
        borderRadius: 18,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Gradient accent bar
            Container(
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [project.accentColor, AppColors.secondary],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Category tag + GitHub icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3.5,
                        ),
                        decoration: BoxDecoration(
                          color: project.accentColor.withAlpha(
                            isDark ? 30 : 15,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: project.accentColor.withAlpha(80),
                          ),
                        ),
                        child: Text(
                          project.category.toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: project.accentColor,
                          ),
                        ),
                      ),
                    ),
                    if (project.liveUrl != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3.5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withAlpha(isDark ? 40 : 25),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.accent.withAlpha(120),
                          ),
                        ),
                        child: Row(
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
                            const Text(
                              "LIVE",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: AppColors.accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    IconButton(
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Icons.code_rounded,
                        size: 18,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                      tooltip: "View GitHub Source",
                      onPressed: () {
                        UrlHelper.launchCustomUrl(
                          project.githubUrl ?? AppStrings.githubUrl,
                        );
                      },
                    ),
                  ],
                ),

                SizedBox(height: isMobile ? 10 : 14),

                // Project Title with Icon
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(isMobile ? 7 : 8),
                      decoration: BoxDecoration(
                        color: project.accentColor.withAlpha(isDark ? 30 : 15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        project.icon,
                        size: isMobile ? 16 : 18,
                        color: project.accentColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        project.title,
                        style: TextStyle(
                          fontSize: isMobile ? 15.5 : 16.5,
                          fontWeight: FontWeight.w800,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Subtitle / short description
                Text(
                  project.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 12.5,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                    height: 1.4,
                  ),
                ),

                SizedBox(height: isMobile ? 12 : 16),

                // Quantified Impact Metric Highlights
                if (project.metrics.isNotEmpty && !isMobile)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF0F172A)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.lightBorder,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: project.metrics.entries.take(2).map((m) {
                        return Expanded(
                          child: Column(
                            children: [
                              Text(
                                m.value,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isMobile ? 12.5 : 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: project.accentColor,
                                ),
                              ),
                              Text(
                                m.key,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: isMobile ? 10 : 10.5,
                                  color: isDark
                                      ? AppColors.textMutedDark
                                      : AppColors.textMutedLight,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                SizedBox(height: isMobile ? 10 : 14),

                // Tech stack tags
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: project.techStack.take(isMobile ? 3 : 4).map((
                    tech,
                  ) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 7 : 8,
                        vertical: isMobile ? 2.5 : 3,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkCard
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isDark
                              ? AppColors.darkBorder
                              : AppColors.lightBorder,
                        ),
                      ),
                      child: Text(
                        tech,
                        style: TextStyle(
                          fontSize: isMobile ? 10.5 : 11,
                          fontWeight: FontWeight.w500,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),

            SizedBox(height: isMobile ? 12 : 16),

            // Bottom trigger + live demo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          "View Details",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 11.5 : 12,
                            fontWeight: FontWeight.w700,
                            color: project.accentColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: project.accentColor,
                      ),
                    ],
                  ),
                ),
                if (project.liveUrl != null)
                  TextButton.icon(
                    onPressed: () =>
                        UrlHelper.launchCustomUrl(project.liveUrl!),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      backgroundColor: AppColors.accent.withAlpha(
                        isDark ? 35 : 22,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(
                      Icons.open_in_new_rounded,
                      size: 13,
                      color: AppColors.accent,
                    ),
                    label: const Text(
                      "Live Demo",
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
