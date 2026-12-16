import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final experiences = PortfolioData.experiences;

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
                badge: "Engineering Track Record",
                title: "Experience & Project Leadership",
                subtitle:
                    "From formal enterprise internships to production-grade institutional clients and self-directed architectures.",
                icon: Icons.timeline_rounded,
              ),

              // Vertical Timeline Nodes
              ...experiences.asMap().entries.map((entry) {
                final index = entry.key;
                final exp = entry.value;
                final isLast = index == experiences.length - 1;

                return _ExperienceTimelineNode(
                  exp: exp,
                  isLast: isLast,
                  isDark: isDark,
                  isMobile: isMobile,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExperienceTimelineNode extends StatelessWidget {
  final ExperienceItem exp;
  final bool isLast;
  final bool isDark;
  final bool isMobile;

  const _ExperienceTimelineNode({
    required this.exp,
    required this.isLast,
    required this.isDark,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isMobile ? 16 : 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Node Indicator Circle
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: isMobile ? 32 : 44,
            height: isMobile ? 32 : 44,
            decoration: BoxDecoration(
              color: exp.accentColor.withAlpha(isDark ? 40 : 25),
              shape: BoxShape.circle,
              border: Border.all(color: exp.accentColor, width: 2),
              boxShadow: [
                BoxShadow(
                  color: exp.accentColor.withAlpha(isDark ? 80 : 40),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                exp.icon,
                size: isMobile ? 15 : 20,
                color: exp.accentColor,
              ),
            ),
          ),
          SizedBox(width: isMobile ? 12 : 18),

          // Experience Card Content
          Expanded(
            child: TiltCard(
              child: GlassContainer(
                padding: EdgeInsets.all(isMobile ? 14 : 26),
                borderRadius: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: Role + Type Badge + Duration
                    if (isMobile)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  exp.role,
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: isDark
                                        ? AppColors.textPrimaryDark
                                        : AppColors.textPrimaryLight,
                                  ),
                                ),
                              ),
                              _buildTypeBadge(
                                exp.typeBadge,
                                exp.accentColor,
                                isDark,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${exp.company} • ${exp.period}",
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: exp.accentColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "${exp.location} • ${exp.duration}",
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark
                                  ? AppColors.textMutedDark
                                  : AppColors.textMutedLight,
                            ),
                          ),
                        ],
                      )
                    else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    Text(
                                      exp.role,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                        color: isDark
                                            ? AppColors.textPrimaryDark
                                            : AppColors.textPrimaryLight,
                                      ),
                                    ),
                                    _buildTypeBadge(
                                      exp.typeBadge,
                                      exp.accentColor,
                                      isDark,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${exp.company} • ${exp.period} • ${exp.location}",
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: exp.accentColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkCard
                                  : AppColors.lightCard,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isDark
                                    ? AppColors.darkBorder
                                    : AppColors.lightBorder,
                              ),
                            ),
                            child: Text(
                              exp.duration,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                              ),
                            ),
                          ),
                        ],
                      ),

                    SizedBox(height: isMobile ? 12 : 16),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: AppColors.darkBorder,
                    ),
                    SizedBox(height: isMobile ? 10 : 14),

                    // Bullet Points
                    ...(isMobile ? exp.achievements.take(2) : exp.achievements)
                        .map(
                          (point) => Padding(
                            padding: EdgeInsets.only(bottom: isMobile ? 8 : 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                    right: 8,
                                  ),
                                  child: Icon(
                                    Icons.arrow_right_alt_rounded,
                                    size: isMobile ? 14 : 16,
                                    color: exp.accentColor,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    point,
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

                    SizedBox(height: isMobile ? 10 : 14),

                    // Skills Gained Tag Row / Column
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Skills Gained:",
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 12,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.textMutedDark
                                : AppColors.textMutedLight,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: (isMobile ? exp.tags.take(3) : exp.tags)
                              .map((tag) {
                                return Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 7 : 9,
                                    vertical: isMobile ? 2.5 : 3.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: exp.accentColor.withAlpha(
                                      isDark ? 25 : 15,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: exp.accentColor.withAlpha(60),
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: TextStyle(
                                      fontSize: isMobile ? 10.5 : 11,
                                      fontWeight: FontWeight.w600,
                                      color: exp.accentColor,
                                    ),
                                  ),
                                );
                              })
                              .toList(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeBadge(String badge, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
      decoration: BoxDecoration(
        color: color.withAlpha(isDark ? 35 : 20),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withAlpha(90), width: 1),
      ),
      child: Text(
        badge,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
