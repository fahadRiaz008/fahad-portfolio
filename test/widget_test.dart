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

    await tester.scrollUntilVisible(
      find.text('Real world projects.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Real world projects.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('From schema to screen.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Flutter'), findsWidgets);
    await tester.scrollUntilVisible(
      find.textContaining('ship it together'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('ship it together'), findsOneWidget);
    expect(find.textContaining('worth shipping'), findsNothing);
  });

  testWidgets('Skills float on desktop width too', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(
      find.text('From schema to screen.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 900));
    final before = tester.getCenter(find.text('PostgreSQL').last).dy;
    await tester.pump(const Duration(milliseconds: 1400));
    final after = tester.getCenter(find.text('PostgreSQL').last).dy;
    expect((after - before).abs(), greaterThan(1.0));
    expect(tester.takeException(), isNull);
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
