import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/portfolio_data.dart';
import '../../core/utils/responsive_layout.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';

class CertificationsSection extends StatefulWidget {
  const CertificationsSection({super.key});

  @override
  State<CertificationsSection> createState() => _CertificationsSectionState();
}

class _CertificationsSectionState extends State<CertificationsSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _shineController;

  @override
  void initState() {
    super.initState();
    _shineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _shineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cert = PortfolioData.psdiCertification;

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
                badge: "Accreditation",
                title: "Government Certification & Credentials",
                subtitle:
                    "Officially certified in modern cross-platform engineering, Firebase integrations, and state architecture.",
                icon: Icons.verified_rounded,
              ),

              TiltCard(
                child: GlassContainer(
                  padding: EdgeInsets.all(isMobile ? 16 : 32),
                  borderRadius: 20,
                  child: Stack(
                    children: [
                      // Shine sweep animation effect
                      Positioned.fill(
                        child: AnimatedBuilder(
                          animation: _shineController,
                          builder: (context, _) {
                            final val = _shineController.value;
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Transform.translate(
                                offset: Offset((val * 1400) - 700, 0),
                                child: Container(
                                  width: 120,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        Colors.white.withAlpha(
                                          isDark ? 15 : 25,
                                        ),
                                        Colors.transparent,
                                      ],
                                      transform: const GradientRotation(0.4),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header: Icon + Title + Issuer + Year
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(isMobile ? 12 : 16),
                                decoration: BoxDecoration(
                                  gradient: AppColors.cyanEmeraldGradient,
                                  borderRadius: BorderRadius.circular(14),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.accent.withAlpha(100),
                                      blurRadius: 14,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.verified_rounded,
                                  color: Colors.white,
                                  size: isMobile ? 22 : 28,
                                ),
                              ),
                              SizedBox(width: isMobile ? 12 : 18),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            cert.title,
                                            style: TextStyle(
                                              fontSize: isMobile ? 16 : 22,
                                              fontWeight: FontWeight.w800,
                                              color: isDark
                                                  ? AppColors.textPrimaryDark
                                                  : AppColors.textPrimaryLight,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: isMobile ? 8 : 10,
                                            vertical: isMobile ? 3 : 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.accent.withAlpha(
                                              isDark ? 35 : 20,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: AppColors.accent.withAlpha(
                                                80,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            cert.year,
                                            style: TextStyle(
                                              fontSize: isMobile ? 11 : 12,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.accent,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      cert.issuer,
                                      style: TextStyle(
                                        fontSize: isMobile ? 12.5 : 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.accent,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: isMobile ? 14 : 20),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            color: AppColors.darkBorder,
                          ),
                          SizedBox(height: isMobile ? 12 : 18),

                          // Description
                          Text(
                            cert.description,
                            style: TextStyle(
                              fontSize: isMobile ? 13 : 15,
                              height: 1.6,
                              color: isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight,
                            ),
                          ),

                          SizedBox(height: isMobile ? 14 : 20),

                          // Curriculum & Key Topics Covered
                          Text(
                            "KEY CURRICULUM MODULES COVERED",
                            style: TextStyle(
                              fontSize: isMobile ? 10.5 : 11.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              color: AppColors.primaryLight,
                            ),
                          ),
                          SizedBox(height: isMobile ? 8 : 12),

                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children:
                                (isMobile ? cert.topics.take(4) : cert.topics)
                                    .map((topic) {
                                      return Container(
                                        constraints: BoxConstraints(
                                          maxWidth: isMobile ? 300 : 520,
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: isMobile ? 9 : 12,
                                          vertical: isMobile ? 4 : 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.darkCard
                                              : AppColors.lightCard,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          border: Border.all(
                                            color: isDark
                                                ? AppColors.darkBorder
                                                : AppColors.lightBorder,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.check_circle_outline,
                                              size: 13,
                                              color: AppColors.accent,
                                            ),
                                            const SizedBox(width: 5),
                                            Flexible(
                                              child: Text(
                                                topic,
                                                style: TextStyle(
                                                  fontSize: isMobile ? 11 : 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: isDark
                                                      ? AppColors
                                                            .textPrimaryDark
                                                      : AppColors
                                                            .textPrimaryLight,
                                                ),
                                              ),
                                            ),
                                          ],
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
            ],
          ),
        ),
      ),
    );
  }
}
