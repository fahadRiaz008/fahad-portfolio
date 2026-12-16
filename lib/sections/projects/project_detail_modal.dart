import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive_layout.dart';
import '../../core/utils/url_helper.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/common/custom_buttons.dart';
import '../../widgets/common/glass_container.dart';

class ProjectDetailModal extends StatelessWidget {
  final ProjectItem project;

  const ProjectDetailModal({super.key, required this.project});

  static void show(BuildContext context, ProjectItem project) {
    final isMobile = ResponsiveLayout.isMobile(context);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 12 : 20,
          vertical: isMobile ? 16 : 24,
        ),
        child: ProjectDetailModal(project: project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveLayout.isMobile(context);
    final size = MediaQuery.of(context).size;

    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: 720,
          maxHeight: size.height * 0.90,
        ),
        child: GlassContainer(
          padding: EdgeInsets.all(isMobile ? 16 : 28),
          borderRadius: 20,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(isMobile ? 9 : 12),
                    decoration: BoxDecoration(
                      color: project.accentColor.withAlpha(isDark ? 35 : 20),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: project.accentColor.withAlpha(80),
                      ),
                    ),
                    child: Icon(
                      project.icon,
                      color: project.accentColor,
                      size: isMobile ? 18 : 22,
                    ),
                  ),
                  SizedBox(width: isMobile ? 10 : 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.title,
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 18,
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        Text(
                          project.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 11.5 : 12.5,
                            color: project.accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),

              Divider(
                height: isMobile ? 20 : 30,
                thickness: 1,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),

              // Content Scrollable
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Impact Metrics Banner
                      if (project.metrics.isNotEmpty) ...[
                        Text(
                          "QUANTIFIED IMPACT & PERFORMANCE",
                          style: TextStyle(
                            fontSize: isMobile ? 10.5 : 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            color: isDark
                                ? AppColors.primaryLight
                                : AppColors.primaryDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: project.metrics.entries.map((entry) {
                            return Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isMobile ? 10 : 14,
                                vertical: isMobile ? 8 : 10,
                              ),
                              decoration: BoxDecoration(
                                color: project.accentColor.withAlpha(
                                  isDark ? 25 : 20,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: project.accentColor.withAlpha(
                                    isDark ? 60 : 90,
                                  ),
                                  width: 1.2,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.value,
                                    style: TextStyle(
                                      fontSize: isMobile ? 15 : 18,
                                      fontWeight: FontWeight.w900,
                                      color: project.accentColor,
                                    ),
                                  ),
                                  Text(
                                    entry.key,
                                    style: TextStyle(
                                      fontSize: isMobile ? 10 : 11,
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? AppColors.textSecondaryDark
                                          : AppColors.textSecondaryLight,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: isMobile ? 16 : 24),
                      ],

                      // Key Engineering Highlights
                      Text(
                        "PROJECT HIGHLIGHTS & ARCHITECTURE",
                        style: TextStyle(
                          fontSize: isMobile ? 10.5 : 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          color: isDark
                              ? AppColors.primaryLight
                              : AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...project.highlights.map(
                        (highlight) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 4,
                                  right: 8,
                                ),
                                child: Icon(
                                  Icons.check_circle_outline,
                                  size: 14,
                                  color: project.accentColor,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  highlight,
                                  style: TextStyle(
                                    fontSize: isMobile ? 12.5 : 13.5,
                                    height: 1.5,
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isMobile ? 14 : 20),

                      // Tech Stack Chips
                      Text(
                        "TECHNOLOGIES UTILIZED",
                        style: TextStyle(
                          fontSize: isMobile ? 10.5 : 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          color: isDark
                              ? AppColors.primaryLight
                              : AppColors.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: project.techStack.map((tech) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 9 : 12,
                              vertical: isMobile ? 4 : 6,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkCard
                                  : const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.lightBorder,
                              ),
                            ),
                            child: Text(
                              tech,
                              style: TextStyle(
                                fontSize: isMobile ? 11 : 12,
                                fontWeight: FontWeight.w600,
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
                ),
              ),

              SizedBox(height: isMobile ? 16 : 24),
              Divider(
                height: 1,
                thickness: 1,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
              SizedBox(height: isMobile ? 12 : 18),

              // Bottom Actions
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 10,
                runSpacing: 10,
                children: [
                  GlassOutlineButton(
                    text: "Close",
                    height: isMobile ? 40 : 44,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  if (project.liveUrl != null)
                    GradientButton(
                      text: "Live Demo",
                      icon: Icons.open_in_new_rounded,
                      height: isMobile ? 40 : 44,
                      onPressed: () {
                        UrlHelper.launchCustomUrl(project.liveUrl!);
                      },
                    ),
                  if (project.githubUrl != null)
                    GradientButton(
                      text: "View on GitHub",
                      icon: Icons.code_rounded,
                      height: isMobile ? 40 : 44,
                      onPressed: () {
                        UrlHelper.launchCustomUrl(
                          project.githubUrl ?? AppStrings.githubUrl,
                        );
                      },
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
