import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('Molten Gold portfolio renders key sections', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Open to Work'), findsWidgets);
    expect(find.textContaining('Software Engineer'), findsWidgets);
    expect(find.textContaining('Govt. Certified'), findsWidgets);
  });

  testWidgets('Mobile portfolio renders without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Open to Work'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
