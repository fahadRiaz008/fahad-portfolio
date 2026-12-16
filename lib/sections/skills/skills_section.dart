import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../models/portfolio_models.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  int _selectedCategoryIndex = 0;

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
                badge: "Technical Arsenal",
                title: "Skills & Core Competencies",
                subtitle:
                    "A curated stack engineered for building blazing-fast mobile and cloud-integrated applications.",
                icon: Icons.bolt_rounded,
              ),

              // Core Proficiency Highlights Bar (Flutter, Dart, GetX, Firebase)
              if (!isMobile) ...[
                _buildCoreProficiencyCard(isDark, isMobile),
                const SizedBox(height: 36),
              ],

              // Category Selector Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: PortfolioData.skillCategories.asMap().entries.map((
                    entry,
                  ) {
                    final index = entry.key;
                    final cat = entry.value;
                    final isSelected = _selectedCategoryIndex == index;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedCategoryIndex = index),
                        showCheckmark: false,
                        avatar: Icon(
                          cat.icon,
                          size: isMobile ? 14 : 16,
                          color: isSelected ? Colors.white : cat.color,
                        ),
                        label: Text(
                          cat.title,
                          style: TextStyle(
                            fontSize: isMobile ? 12 : 13.5,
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
                          borderRadius: BorderRadius.circular(12),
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
              ),

              SizedBox(height: isMobile ? 20 : 28),

              // Category Skills Grid
              _buildCategorySkillGrid(
                PortfolioData.skillCategories[_selectedCategoryIndex],
                isDark,
                isMobile,
                isDesktop,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoreProficiencyCard(bool isDark, bool isMobile) {
    final coreSkills = [
      {
        "name": "Flutter Framework",
        "pct": 0.95,
        "color": const Color(0xFF02569B),
      },
      {"name": "Dart Language", "pct": 0.92, "color": const Color(0xFF0175C2)},
      {
        "name": "GetX State Architecture",
        "pct": 0.90,
        "color": AppColors.accentPurple,
      },
      {
        "name": "Firebase Realtime & Auth",
        "pct": 0.88,
        "color": const Color(0xFFFFA000),
      },
    ];

    return GlassContainer(
      padding: EdgeInsets.all(isMobile ? 16 : 28),
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 18,
                color: AppColors.accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Primary Engineering Proficiencies",
                  style: TextStyle(
                    fontSize: isMobile ? 14.5 : 16,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 14 : 20),
          ...coreSkills.map((skill) {
            final double pct = skill["pct"] as double;
            final Color color = skill["color"] as Color;
            final String name = skill["name"] as String;

            return Padding(
              padding: EdgeInsets.only(bottom: isMobile ? 10 : 14),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 12.5 : 13.5,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${(pct * 100).toInt()}%",
                        style: TextStyle(
                          fontSize: isMobile ? 12 : 13,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      height: isMobile ? 6 : 8,
                      width: double.infinity,
                      color: isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFE2E8F0),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: pct,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [color.withAlpha(200), color],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCategorySkillGrid(
    SkillCategory category,
    bool isDark,
    bool isMobile,
    bool isDesktop,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = isDesktop
            ? 3
            : (constraints.maxWidth < 320 ? 1 : 2);
        double spacing = isMobile ? 10 : 14;
        double itemWidth =
            (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
            crossAxisCount;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: category.skills.map((skill) {
            final skillColor = skill.color ?? category.color;

            return SizedBox(
              width: itemWidth,
              child: TiltCard(
                child: GlassContainer(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 12 : 18,
                    vertical: isMobile ? 12 : 16,
                  ),
                  borderRadius: 14,
                  child: Row(
                    children: [
                      Container(
                        width: isMobile ? 8 : 10,
                        height: isMobile ? 8 : 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: skillColor,
                          boxShadow: [
                            BoxShadow(
                              color: skillColor.withAlpha(120),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: isMobile ? 8 : 14),
                      Expanded(
                        child: Text(
                          skill.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 12.5 : 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                      ),
                      if (skill.isCore)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isMobile ? 6 : 8,
                            vertical: isMobile ? 2 : 3,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.primary.withAlpha(35)
                                : const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.primary.withAlpha(80)
                                  : const Color(0xFFC7D2FE),
                            ),
                          ),
                          child: Text(
                            "Core",
                            style: TextStyle(
                              fontSize: isMobile ? 10 : 11,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? AppColors.primaryLight
                                  : AppColors.primaryDark,
                            ),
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
}
