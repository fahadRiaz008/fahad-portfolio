import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/contact_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/responsive_layout.dart';
import '../../core/utils/url_helper.dart';
import '../../widgets/animations/tilt_card.dart';
import '../../widgets/common/custom_buttons.dart';
import '../../widgets/common/glass_container.dart';
import '../../widgets/common/section_header.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final contactController = Get.put(ContactController());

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
                badge: "Let's Connect",
                title: "Get In Touch & Hire Me",
                subtitle:
                    "Looking for a skilled Flutter Developer or Software Engineer? Let's build something remarkable together.",
                icon: Icons.mark_email_read_rounded,
              ),

              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Direct Info Cards & Channels
                        Expanded(
                          flex: 5,
                          child: _buildContactInfo(isDark, isMobile),
                        ),
                        const SizedBox(width: 36),
                        // Right Column: Interactive Validated Contact Form
                        Expanded(
                          flex: 6,
                          child: _buildContactForm(context, contactController, isDark, isMobile),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        _buildContactInfo(isDark, isMobile),
                        const SizedBox(height: 36),
                        _buildContactForm(context, contactController, isDark, isMobile),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo(bool isDark, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Direct Communication Channels",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "I am open to full-time roles, freelance projects, and remote Flutter engineering contracts.",
          style: TextStyle(
            fontSize: 14,
            height: 1.6,
            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
          ),
        ),
        const SizedBox(height: 24),

        _buildContactCard(
          icon: Icons.email_rounded,
          title: "Email Address",
          value: AppStrings.email,
          color: AppColors.primary,
          isDark: isDark,
          onTap: () => UrlHelper.sendEmail(toEmail: AppStrings.email),
        ),
        const SizedBox(height: 14),

        _buildContactCard(
          icon: Icons.phone_rounded,
          title: "Phone / Direct Line",
          value: AppStrings.phone,
          color: AppColors.secondary,
          isDark: isDark,
          onTap: () => UrlHelper.makePhoneCall(AppStrings.phone),
        ),
        const SizedBox(height: 14),

        _buildContactCard(
          icon: Icons.chat_rounded,
          title: "WhatsApp Chat",
          value: AppStrings.phone,
          color: AppColors.accent,
          isDark: isDark,
          onTap: () => UrlHelper.launchCustomUrl(AppStrings.whatsappUrl),
        ),
        const SizedBox(height: 14),

        _buildContactCard(
          icon: Icons.work_rounded,
          title: "LinkedIn Profile",
          value: "linkedin.com/in/${AppStrings.linkedinUsername}",
          color: AppColors.accentPurple,
          isDark: isDark,
          onTap: () => UrlHelper.launchCustomUrl(AppStrings.linkedinUrl),
        ),
        const SizedBox(height: 14),

        _buildContactCard(
          icon: Icons.location_on_rounded,
          title: "Location",
          value: AppStrings.location,
          color: AppColors.accentOrange,
          isDark: isDark,
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return TiltCard(
      onTap: onTap,
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        borderRadius: 14,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withAlpha(isDark ? 30 : 15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactForm(
    BuildContext context,
    ContactController controller,
    bool isDark,
    bool isMobile,
  ) {
    return GlassContainer(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      borderRadius: 20,
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Send a Direct Message",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Fill out this form and it will prepare a pre-formatted message sent directly to Fahad.",
              style: TextStyle(
                fontSize: 13.5,
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 24),

            // Name Field
            TextFormField(
              controller: controller.nameController,
              validator: controller.validateName,
              decoration: const InputDecoration(
                labelText: "Your Full Name *",
                prefixIcon: Icon(Icons.person_outline, size: 20),
                hintText: "e.g. John Doe / Tech Recruiter",
              ),
            ),
            const SizedBox(height: 18),

            // Email Field
            TextFormField(
              controller: controller.emailController,
              validator: controller.validateEmail,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: "Your Email Address *",
                prefixIcon: Icon(Icons.email_outlined, size: 20),
                hintText: "name@company.com",
              ),
            ),
            const SizedBox(height: 18),

            // Message Field
            TextFormField(
              controller: controller.messageController,
              validator: controller.validateMessage,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Your Message *",
                prefixIcon: Padding(
                  padding: EdgeInsets.only(bottom: 50),
                  child: Icon(Icons.chat_bubble_outline, size: 20),
                ),
                hintText: "Tell me about your project, timeline, or job role...",
              ),
            ),
            const SizedBox(height: 24),

            // Submit Button
            Obx(() {
              return GradientButton(
                text: "Send Message Now",
                icon: Icons.send_rounded,
                width: double.infinity,
                height: 50,
                isLoading: controller.isSubmitting.value,
                onPressed: () => controller.submitContactForm(context),
              );
            }),
          ],
        ),
      ),
    );
  }
}
