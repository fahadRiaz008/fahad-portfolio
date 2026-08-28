import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../core/constants/portfolio_data.dart';
import '../core/utils/responsive_layout.dart';
import '../core/utils/url_helper.dart';
import 'common/custom_buttons.dart';
import 'common/glass_container.dart';

class ResumeModal extends StatelessWidget {
  const ResumeModal({super.key});

  static void show(BuildContext context) {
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
        child: const ResumeModal(),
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
                children: [
                  Container(
                    padding: EdgeInsets.all(isMobile ? 8 : 10),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(30),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.picture_as_pdf_rounded,
                      color: const Color(0xFFEF4444),
                      size: isMobile ? 18 : 22,
                    ),
                  ),
                  SizedBox(width: isMobile ? 10 : 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Fahad Riaz — Resume",
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                          ),
                        ),
                        Text(
                          "Flutter Developer | Software Engineer",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isMobile ? 11.5 : 13,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              Divider(
                height: isMobile ? 20 : 32,
                thickness: 1,
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),

              // Summary Preview Box
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bio overview
                      _buildSectionTitle("PROFESSIONAL SUMMARY", isDark, isMobile),
                      const SizedBox(height: 6),
                      Text(
                        AppStrings.aboutSummary,
                        style: TextStyle(
                          fontSize: isMobile ? 12.5 : 13.5,
                          height: 1.55,
                          color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                        ),
                      ),
                      SizedBox(height: isMobile ? 14 : 20),

                      // Key Qualifications
                      _buildSectionTitle("CORE QUALIFICATIONS", isDark, isMobile),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _buildChip("BS Software Engineering (CGPA 3.38)", AppColors.primary, isDark, isMobile),
                          _buildChip("Flutter Developer Intern (DevEx)", AppColors.secondary, isDark, isMobile),
                          _buildChip("PSDI Govt. Certified Flutter Developer", AppColors.accent, isDark, isMobile),
                          _buildChip("Firebase Realtime & Auth", AppColors.accentOrange, isDark, isMobile),
                          _buildChip("GetX Architecture", AppColors.accentPurple, isDark, isMobile),
                        ],
                      ),
                      SizedBox(height: isMobile ? 14 : 20),

                      // Education
                      _buildSectionTitle("EDUCATION", isDark, isMobile),
                      const SizedBox(height: 8),
                      ...PortfolioData.education.map(
                        (edu) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 3, right: 8),
                                child: Icon(
                                  Icons.school,
                                  size: isMobile ? 14 : 16,
                                  color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${edu.degree} — ${edu.institution}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: isMobile ? 12.5 : 13.5,
                                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                                      ),
                                    ),
                                    Text(
                                      "${edu.period} • ${edu.gradeOrCgpa}",
                                      style: TextStyle(
                                        fontSize: isMobile ? 11 : 12,
                                        color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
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

              // Action Buttons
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
                  GradientButton(
                    text: "Download PDF",
                    icon: Icons.download_rounded,
                    height: isMobile ? 40 : 44,
                    onPressed: () {
                      UrlHelper.downloadResume();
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

  Widget _buildSectionTitle(String title, bool isDark, bool isMobile) {
    return Text(
      title,
      style: TextStyle(
        fontSize: isMobile ? 10.5 : 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
        color: isDark ? AppColors.primaryLight : AppColors.primaryDark,
      ),
    );
  }

  Widget _buildChip(String label, Color color, bool isDark, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 8 : 10,
        vertical: isMobile ? 3.5 : 5,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(isDark ? 30 : 20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(isDark ? 60 : 90), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: isMobile ? 11 : 12,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        ),
      ),
    );
  }
}

