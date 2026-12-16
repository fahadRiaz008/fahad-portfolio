import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/animations/countup_text.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/mobile_carousel.dart';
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
        horizontal: isMobile ? 16 : 36,
        vertical: isMobile ? 20 : 48,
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
                padding: EdgeInsets.all(isMobile ? 18 : 32),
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
                              fontSize: isMobile ? 17 : 22,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.textPrimaryDark
                                  : AppColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            isMobile
                                ? "Software Engineering graduate (CGPA 3.38/4.0) and certified Flutter developer building complete live systems with Supabase and Firebase."
                                : AppStrings.aboutSummary,
                            style: TextStyle(
                              fontSize: isMobile ? 13.5 : 16,
                              height: 1.65,
                              color: isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: isMobile ? 16 : 36),

              // Animated Impact Stats Grid (3 Cards)
              _buildStatsGrid(context, isMobile, isDesktop, isDark),

              SizedBox(height: isMobile ? 20 : 48),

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

    if (isMobile) {
      return MobileCarousel(
        count: stats.length,
        height: 124,
        colorAt: (i) => stats[i].color,
        builder: (context, i) => _buildMobileStatCard(stats[i], isDark),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = isDesktop
            ? 3
            : (constraints.maxWidth < 560 ? 1 : 3);
        double spacing = isMobile ? 12 : 16;
        double itemWidth =
            (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
            crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: stats.map((stat) {
            final isCGPA = stat.label.contains("CGPA");

            return SizedBox(
              width: itemWidth,
              child: TiltCard(
                child: GlassContainer(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 14 : 20,
                    vertical: isMobile ? 16 : 24,
                  ),
                  borderRadius: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.all(isMobile ? 8 : 10),
                            decoration: BoxDecoration(
                              color: stat.color.withAlpha(isDark ? 35 : 20),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              stat.icon,
                              color: stat.color,
                              size: isMobile ? 17 : 20,
                            ),
                          ),
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: stat.color,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: isMobile ? 10 : 16),
                      if (stat.showCount)
                        CountUpText(
                          targetValue: stat.count,
                          prefix: stat.prefix,
                          suffix: stat.suffix,
                          isDecimal: isCGPA,
                          style: TextStyle(
                            fontSize: isMobile ? 25 : 32,
                            fontWeight: FontWeight.w900,
                            color: stat.color,
                            letterSpacing: -0.5,
                          ),
                        )
                      else
                        Text(
                          stat.label,
                          style: TextStyle(
                            fontSize: isMobile ? 19 : 24,
                            fontWeight: FontWeight.w900,
                            color: stat.color,
                            letterSpacing: -0.5,
                          ),
                        ),
                      const SizedBox(height: 4),
                      if (stat.showCount)
                        Text(
                          stat.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 13.5 : 15,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                      const SizedBox(height: 2),
                      Text(
                        stat.sublabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isMobile ? 11.5 : 12.5,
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
          }).toList(),
        );
      },
    );
  }

  Widget _buildMobileStatCard(StatItem stat, bool isDark) {
    final isCGPA = stat.label.contains("CGPA");
    final headingStyle = TextStyle(
      fontSize: 19,
      fontWeight: FontWeight.w900,
      color: stat.color,
      letterSpacing: -0.5,
    );
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 16,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: stat.color.withAlpha(isDark ? 35 : 20),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(stat.icon, color: stat.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (stat.showCount)
                  CountUpText(
                    targetValue: stat.count,
                    prefix: stat.prefix,
                    suffix: stat.suffix,
                    isDecimal: isCGPA,
                    style: headingStyle,
                  )
                else
                  Text(
                    stat.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: headingStyle,
                  ),
                const SizedBox(height: 3),
                if (stat.showCount)
                  Text(
                    stat.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                    ),
                  ),
                Text(
                  stat.sublabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.3,
                    color: isDark
                        ? AppColors.textMutedDark
                        : AppColors.textMutedLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
            const Icon(
              Icons.school_rounded,
              size: 22,
              color: AppColors.primaryLight,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Academic Milestones & Education",
                style: TextStyle(
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 16 : 24),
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
      padding: EdgeInsets.only(bottom: isMobile ? 14 : 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Node Circle
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: isMobile ? 30 : 36,
            height: isMobile ? 30 : 36,
            decoration: BoxDecoration(
              color: item.color.withAlpha(isDark ? 40 : 20),
              shape: BoxShape.circle,
              border: Border.all(color: item.color, width: 2),
            ),
            child: Center(
              child: Icon(
                item.icon,
                size: isMobile ? 14 : 16,
                color: item.color,
              ),
            ),
          ),
          SizedBox(width: isMobile ? 12 : 16),

          // Content Card
          Expanded(
            child: GlassContainer(
              padding: EdgeInsets.all(isMobile ? 14 : 18),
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
                                fontSize: isMobile ? 14.5 : 16,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? AppColors.textPrimaryDark
                                    : AppColors.textPrimaryLight,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.institution,
                              style: TextStyle(
                                fontSize: isMobile ? 12.5 : 13.5,
                                fontWeight: FontWeight.w500,
                                color: item.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 8 : 10,
                          vertical: isMobile ? 3 : 4,
                        ),
                        decoration: BoxDecoration(
                          color: item.color.withAlpha(isDark ? 35 : 20),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: item.color.withAlpha(80)),
                        ),
                        child: Text(
                          item.gradeOrCgpa,
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 12,
                            fontWeight: FontWeight.w700,
                            color: item.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (!isMobile) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.description,
                      style: TextStyle(
                        fontSize: isMobile ? 12.5 : 13,
                        height: 1.5,
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
