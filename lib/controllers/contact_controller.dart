import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_strings.dart';
import '../core/utils/url_helper.dart';

class ContactController extends GetxController {
  static ContactController get to => Get.find<ContactController>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxBool isSubmitting = false.obs;
  final RxBool isSuccess = false.obs;
  final RxString statusMessage = ''.obs;

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your name";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your email";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return "Please enter a valid email address";
    }
    return null;
  }

  String? validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please write a brief message";
    }
    if (value.trim().length < 10) {
      return "Message must be at least 10 characters";
    }
    return null;
  }

  Future<void> submitContactForm(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isSubmitting.value = true;
    statusMessage.value = 'Preparing message...';

    final name = nameController.text.trim();
    final senderEmail = emailController.text.trim();
    final msg = messageController.text.trim();

    // Simulate instant sending + launch direct mailto client
    await Future.delayed(const Duration(milliseconds: 600));

    final emailBody = "Sender Name: $name\nSender Email: $senderEmail\n\nMessage:\n$msg";

    await UrlHelper.sendEmail(
      toEmail: AppStrings.email,
      subject: "Portfolio Inquiry from $name",
      body: emailBody,
    );

    isSubmitting.value = false;
    isSuccess.value = true;
    statusMessage.value = 'Thank you! Your email client has been opened to send this directly to Fahad.';

    nameController.clear();
    emailController.clear();
    messageController.clear();

    if (context.mounted) {
      Get.snackbar(
        "Message Initiated",
        "Your message is ready in your email app. Fahad will get back to you promptly!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF10B981),
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.check_circle_outline, color: Colors.white),
      );
    }
  }
}
