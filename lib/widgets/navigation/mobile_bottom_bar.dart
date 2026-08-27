import 'package:flutter/material.dart';
import '../../controllers/portfolio_controller.dart';
import '../common/custom_buttons.dart';
import '../common/glass_container.dart';
import '../resume_modal.dart';

class MobileBottomBar extends StatelessWidget {
  const MobileBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolioController = PortfolioController.to;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: GlassContainer(
        borderRadius: 24,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: isDark ? const Color(0xE60E1626) : const Color(0xF8FFFFFF),
        child: Row(
          children: [
            Expanded(
              child: GlassOutlineButton(
                text: "Projects",
                icon: Icons.layers_rounded,
                height: 42,
                onPressed: () => portfolioController.scrollToSection('Projects'),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.picture_as_pdf_rounded, size: 20, color: Color(0xFFEF4444)),
              tooltip: "Resume",
              onPressed: () => ResumeModal.show(context),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GradientButton(
                text: "Hire Me",
                icon: Icons.send_rounded,
                height: 42,
                onPressed: () => portfolioController.scrollToSection('Contact'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
