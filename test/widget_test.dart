import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:portfolio/core/theme/theme_controller.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('Portfolio app smoke test', (WidgetTester tester) async {
    Get.put(ThemeController());
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(FahadPortfolioApp), findsOneWidget);
  });
}
