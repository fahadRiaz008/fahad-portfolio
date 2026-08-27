import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PortfolioController extends GetxController {
  static PortfolioController get to => Get.find<PortfolioController>();

  final ScrollController scrollController = ScrollController();

  final RxDouble scrollProgress = 0.0.obs;
  final RxString activeSection = 'Hero'.obs;
  final RxString selectedProjectCategory = 'All'.obs;
  final RxBool statsTriggered = false.obs;

  // GlobalKeys for sections to scroll to smoothly
  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey certificationsKey = GlobalKey();
  final GlobalKey resumeKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;

    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;

    if (maxScroll > 0) {
      scrollProgress.value = (currentScroll / maxScroll).clamp(0.0, 1.0);
    }

    if (currentScroll > 200 && !statsTriggered.value) {
      statsTriggered.value = true;
    }
  }

  void scrollToSection(String section) {
    activeSection.value = section;
    GlobalKey? targetKey;

    switch (section.toLowerCase()) {
      case 'about':
        targetKey = aboutKey;
        break;
      case 'skills':
        targetKey = skillsKey;
        break;
      case 'experience':
        targetKey = experienceKey;
        break;
      case 'projects':
        targetKey = projectsKey;
        break;
      case 'certifications':
        targetKey = certificationsKey;
        break;
      case 'resume':
        targetKey = resumeKey;
        break;
      case 'contact':
        targetKey = contactKey;
        break;
      case 'hero':
      default:
        targetKey = heroKey;
        break;
    }

    if (targetKey.currentContext != null) {
      Scrollable.ensureVisible(
        targetKey.currentContext!,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    } else {
      // Fallback scroll to top or offset
      if (section.toLowerCase() == 'hero') {
        scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOutCubic,
        );
      }
    }
  }

  void setProjectCategory(String category) {
    selectedProjectCategory.value = category;
  }
}
