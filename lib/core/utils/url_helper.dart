import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_assets.dart';
import '../constants/app_strings.dart';
import '../constants/resume_raw_data.dart';
import 'analytics.dart';
import 'file_saver.dart';

class UrlHelper {
  UrlHelper._();

  static Future<bool> downloadResume() async {
    Analytics.resumeDownload();
    const fileName = "Fahad_Riaz_Resume.pdf";
    try {
      if (kIsWeb) {
        try {
          // Decode embedded base64 PDF bytes directly
          final bytes = base64Decode(ResumeRawData.pdfBase64);
          downloadBytes(bytes, fileName);
          return true;
        } catch (e) {
          // Fallback to loading via Flutter Asset Bundle
          try {
            final byteData = await rootBundle.load(AppAssets.resumePdf);
            final bytes = byteData.buffer.asUint8List();
            downloadBytes(bytes, fileName);
            return true;
          } catch (e2) {
            downloadFile('assets/docs/$fileName', fileName);
            return true;
          }
        }
      } else {
        return await launchCustomUrl(AppStrings.resumePdfUrl);
      }
    } catch (e) {
      debugPrint("Error downloading resume: $e");
      return await launchCustomUrl(AppStrings.resumePdfUrl);
    }
  }

  static Future<bool> launchCustomUrl(String urlString) async {
    try {
      final Uri uri = Uri.parse(urlString);
      if (await canLaunchUrl(uri)) {
        return await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
        );
      } else {
        debugPrint("Could not launch $urlString");
        return false;
      }
    } catch (e) {
      debugPrint("Error launching url: $e");
      return false;
    }
  }

  static Future<bool> sendEmail({
    required String toEmail,
    String subject = "Portfolio Inquiry / Job Opportunity",
    String body = "Hi Fahad,\n\nI reviewed your portfolio and would love to connect.",
  }) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: toEmail,
      queryParameters: {
        'subject': subject,
        'body': body,
      },
    );
    try {
      return await launchUrl(uri);
    } catch (e) {
      debugPrint("Error sending email: $e");
      return false;
    }
  }

  static Future<bool> makePhoneCall(String phoneNumber) async {
    final cleanNumber = phoneNumber.replaceAll(' ', '').replaceAll('-', '');
    final Uri uri = Uri(scheme: 'tel', path: cleanNumber);
    try {
      return await launchUrl(uri);
    } catch (e) {
      debugPrint("Error launching phone call: $e");
      return false;
    }
  }
}
