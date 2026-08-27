import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive_layout.dart';
import '../../core/utils/url_helper.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/custom_buttons.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';
import '../../widgets/resume_modal.dart';

class ResumeSection extends StatelessWidget {
  const ResumeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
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
                badge: "Curriculum Vitae",
                title: "Resume & Professional Credentials",
                subtitle:
                    "A consolidated overview of my technical qualifications, software engineering degree, and project milestones.",
                icon: Icons.description_rounded,
              ),

              TiltCard(
                child: GlassContainer(
                  padding: EdgeInsets.all(isMobile ? 20 : 36),
                  borderRadius: 20,
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444).withAlpha(isDark ? 35 : 20),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: const Color(0xFFEF4444).withAlpha(80)),
                            ),
                            child: const Icon(
                              Icons.picture_as_pdf_rounded,
                              color: Color(0xFFEF4444),
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Fahad Riaz — Official Developer Resume",
                                  style: TextStyle(
                                    fontSize: isMobile ? 18 : 22,
                                    fontWeight: FontWeight.w800,
                                    color: isDark
                                        ? AppColors.textPrimaryDark
                                        : AppColors.textPrimaryLight,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  "PDF Document • Updated 2025 • Full Academic & Project Dossier",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.primaryLight,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Divider(
                          height: 1, thickness: 1, color: AppColors.darkBorder),
                      const SizedBox(height: 24),

                      // Quick Highlights Grid inside Resume Card
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        children: [
                          _buildResumeBadge(
                            icon: Icons.school_rounded,
                            title: "BS Software Engineering",
                            desc: "CGPA 3.38 / 4.00 (UOG)",
                            isDark: isDark,
                          ),
                          _buildResumeBadge(
                            icon: Icons.work_outline_rounded,
                            title: "DevEx Flutter Intern",
                            desc: "3 Months Experience",
                            isDark: isDark,
                          ),
                          _buildResumeBadge(
                            icon: Icons.verified_rounded,
                            title: "PSDI Certified",
                            desc: "Flutter App Development",
                            isDark: isDark,
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Actions: "Download PDF" & "View Full Resume Modal"
                      Wrap(
                        spacing: 16,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          GradientButton(
                            text: "Download Resume PDF",
                            icon: Icons.file_download_rounded,
                            height: 48,
                            onPressed: () {
                              UrlHelper.downloadResume();
                            },
                          ),
                          GlassOutlineButton(
                            text: "View Full Resume Modal",
                            icon: Icons.fullscreen_rounded,
                            height: 48,
                            onPressed: () => ResumeModal.show(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResumeBadge({
    required IconData icon,
    required String title,
    required String desc,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.secondary),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 11.5,
                  color: isDark
                      ? AppColors.textMutedDark
                      : AppColors.textMutedLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
