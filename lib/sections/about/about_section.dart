import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/animations/countup_text.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 36,
        vertical: 48,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const SectionHeader(
                badge: "About Me",
                title: "Crafting High-Performance Mobile Experiences",
                subtitle:
                    "Dedicated Software Engineering graduate bridging modern UI engineering with scalable backend cloud systems.",
                icon: Icons.person_rounded,
              ),

              // Bio Narrative Card
              GlassContainer(
                padding: EdgeInsets.all(isMobile ? 20 : 32),
                borderRadius: 20,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isMobile) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.format_quote_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 24),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Software Engineering & Mobile Specialization",
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 22,
                              fontWeight: FontWeight.w700,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            AppStrings.aboutSummary,
                            style: TextStyle(
                              fontSize: isMobile ? 14.5 : 16,
                              height: 1.7,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Animated Impact Stats Grid (4 Cards)
              _buildStatsGrid(context, isMobile, isDesktop, isDark),

              const SizedBox(height: 48),

              // Education Timeline Card
              _buildEducationTimeline(context, isMobile, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(
    BuildContext context,
    bool isMobile,
    bool isDesktop,
    bool isDark,
  ) {
    final stats = PortfolioData.stats;

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = isDesktop ? 4 : (isMobile ? 1 : 2);
        double spacing = 16;
        double itemWidth = (constraints.maxWidth - (spacing * (crossAxisCount - 1))) / crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: stats.map((stat) {
            final isCGPA = stat.label.contains("CGPA");

            return SizedBox(
              width: itemWidth,
              child: TiltCard(
                child: GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  borderRadius: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: stat.color.withAlpha(isDark ? 35 : 20),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(stat.icon, color: stat.color, size: 20),
                          ),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: stat.color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      CountUpText(
                        targetValue: stat.count,
                        prefix: stat.prefix,
                        suffix: stat.suffix,
                        isDecimal: isCGPA,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: stat.color,
                          letterSpacing: -1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        stat.label,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stat.sublabel,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildEducationTimeline(
    BuildContext context,
    bool isMobile,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.school_rounded, size: 22, color: AppColors.primaryLight),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                "Academic Milestones & Education",
                style: TextStyle(
                  fontSize: isMobile ? 20 : 24,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        ...PortfolioData.education.asMap().entries.map((entry) {
          final index = entry.key;
          final edu = entry.value;
          final isLast = index == PortfolioData.education.length - 1;

          return _EducationTimelineRow(
            item: edu,
            isLast: isLast,
            isDark: isDark,
            isMobile: isMobile,
          );
        }),
      ],
    );
  }
}

class _EducationTimelineRow extends StatelessWidget {
  final EducationItem item;
  final bool isLast;
  final bool isDark;
  final bool isMobile;

  const _EducationTimelineRow({
    required this.item,
    required this.isLast,
    required this.isDark,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Node Circle
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: item.color.withAlpha(isDark ? 40 : 20),
              shape: BoxShape.circle,
              border: Border.all(color: item.color, width: 2),
            ),
            child: Center(
              child: Icon(item.icon, size: 16, color: item.color),
            ),
          ),
          const SizedBox(width: 16),

          // Content Card
          Expanded(
            child: GlassContainer(
              padding: const EdgeInsets.all(18),
              borderRadius: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.degree,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.institution,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: item.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: item.color.withAlpha(isDark ? 35 : 20),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: item.color.withAlpha(80)),
                        ),
                        child: Text(
                          item.gradeOrCgpa,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: item.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.description,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
