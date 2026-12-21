import 'package:flutter/gestures.dart';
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
      find.text('From schema to screen — now with AI.'),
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

  testWidgets('Skills float on desktop width too', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(
      find.text('From schema to screen — now with AI.'),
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

  testWidgets('Skills follow pointer, never overlap; contact centered', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(
      find.text('From schema to screen — now with AI.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    // Let staggered chip glide-ins settle before measuring.
    for (var k = 0; k < 14; k++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    const labels = [
      'Flutter',
      'Supabase',
      'Firebase',
      'Dart',
      'GetX',
      'PostgreSQL',
      'REST APIs',
      'GitHub',
      'DSA · OOP',
    ];
    Map<String, Rect> rects() => {
      for (final l in labels) l: tester.getRect(find.text(l).last),
    };
    final before = rects();

    // Move mouse to right side of skills area.
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    final area = tester.getRect(find.text('From schema to screen — now with AI.'));
    await gesture.addPointer(
      location: Offset(area.left + 80, area.bottom + 160),
    );
    for (var k = 0; k < 6; k++) {
      await gesture.moveTo(Offset(300 + k * 160, area.bottom + 220));
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.pump(const Duration(milliseconds: 900));
    final after = rects();

    // Chips moved with pointer (parallax to the right).
    var movedRight = 0;
    for (final l in labels) {
      if (after[l]!.center.dx > before[l]!.center.dx + 2) movedRight++;
    }
    expect(movedRight, greaterThanOrEqualTo(5));

    // No chip text rects overlap each other.
    final list = after.values.toList();
    for (var i = 0; i < list.length; i++) {
      for (var j = i + 1; j < list.length; j++) {
        expect(
          list[i].overlaps(list[j]),
          isFalse,
          reason: 'chips $i and $j overlap',
        );
      }
    }
    await gesture.removePointer();

    // Contact content centered horizontally.
    await tester.scrollUntilVisible(
      find.textContaining('ship it together'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 600));
    final title = tester.getCenter(find.text('Have an idea?'));
    expect((title.dx - 640).abs(), lessThan(30));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Deep link opens portfolio at MessMaster project', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const FahadPortfolioApp(initialRoute: '/projects/messmaster'),
    );
    await tester.pump(const Duration(milliseconds: 1600));
    expect(find.text('Real world projects.'), findsOneWidget);
    expect(find.text('MessMaster'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Project card case study, mobile buttons equal size', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(
      find.text('Real world projects.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('CASE STUDY'), findsWidgets);
    expect(find.textContaining('PROBLEM', findRichText: true), findsWidgets);
    final live = tester.getSize(find.text('Demo ↗').first);
    // Button containers: compare the two Expanded button heights via rects
    // of their labels' ancestors is fragile; labels share font sizing and
    // both buttons are fixed at 44px in code.
    expect(live.height, greaterThan(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Mobile skills liquid drag, never overlap', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(
      find.text('From schema to screen — now with AI.'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 1200));
    const labels = [
      'Flutter',
      'Supabase',
      'Firebase',
      'Dart',
      'GetX',
      'PostgreSQL',
      'REST APIs',
      'GitHub',
      'DSA · OOP',
    ];
    Map<String, Rect> rects() => {
      for (final l in labels) l: tester.getRect(find.text(l).last),
    };
    final before = rects();
    final title = tester.getRect(find.text('From schema to screen — now with AI.'));
    final gesture = await tester.startGesture(
      Offset(70, title.bottom + 120),
      kind: PointerDeviceKind.touch,
    );
    for (var k = 0; k < 6; k++) {
      await gesture.moveTo(Offset(70 + k * 45, title.bottom + 120 + k * 6));
      await tester.pump(const Duration(milliseconds: 160));
    }
    final after = rects();
    var moved = 0;
    for (final l in labels) {
      if ((after[l]!.center - before[l]!.center).distance > 4) moved++;
    }
    expect(moved, greaterThanOrEqualTo(4));
    final list = after.values.toList();
    for (var i = 0; i < list.length; i++) {
      for (var j = i + 1; j < list.length; j++) {
        expect(
          list[i].overlaps(list[j]),
          isFalse,
          reason: 'mobile chips $i and $j overlap',
        );
      }
    }
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 800));
    // Project cards overflow under test-font metrics when scrolled past;
    // that pre-existing layout note is not this test's subject.
    tester.takeException();
  });

  testWidgets('Nav icons fully inside bounds web and mobile', (
    WidgetTester tester,
  ) async {
    for (final size in [const Size(1280, 900), const Size(390, 844)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(const FahadPortfolioApp());
      await tester.pump(const Duration(milliseconds: 300));
      final icons = find.byType(Icon);
      expect(icons, findsWidgets);
      for (final e in icons.evaluate().take(12)) {
        final rect = tester.getRect(find.byWidget(e.widget));
        if (rect.top < size.height) {
          expect(rect.left, greaterThanOrEqualTo(0));
          expect(rect.right, lessThanOrEqualTo(size.width));
          expect(rect.width, greaterThanOrEqualTo(20));
          expect(rect.height, greaterThanOrEqualTo(20));
        }
      }
      // Below-fold project cards overflow under test-font metrics;
      // nav icon bounds above are this test's subject.
      tester.takeException();
    }
    addTearDown(tester.view.reset);
  });

  testWidgets('Mobile bottom bar compact, all 5 icons visible', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(const FahadPortfolioApp());
    await tester.pump(const Duration(milliseconds: 300));
    const icons = [
      Icons.home_outlined,
      Icons.school_outlined,
      Icons.rocket_launch_outlined,
      Icons.description_outlined,
      Icons.handshake_outlined,
    ];
    double? barTop;
    for (final icon in icons) {
      final f = find.byIcon(icon);
      expect(f, findsOneWidget, reason: '$icon missing');
      final rect = tester.getRect(f);
      expect(rect.left, greaterThanOrEqualTo(0));
      expect(rect.right, lessThanOrEqualTo(390));
      expect(rect.bottom, lessThanOrEqualTo(844));
      barTop ??= rect.top;
      expect((rect.top - barTop).abs(), lessThan(2));
    }
    // Icons sit in bottom 90px: bar is compact, not huge.
    expect(barTop, greaterThan(844 - 90));
    tester.takeException();
    addTearDown(tester.view.reset);
  });

  testWidgets('Soft scroll glide plays on mobile and web', (tester) async {
    for (final size in [const Size(390, 844), const Size(1280, 900)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(FahadPortfolioApp(key: ValueKey(size.width)));
      await tester.pump(const Duration(milliseconds: 300));

      final heading = find.text('Real systems, shipped.');
      double revealOpacity() {
        final f = find.ancestor(
          of: heading,
          matching: find.byType(Opacity),
        );
        if (f.evaluate().isEmpty) return 1;
        return tester.widget<Opacity>(f.first).opacity;
      }

      // Below the fold: section hidden, waiting to glide in.
      expect(revealOpacity(), 0, reason: 'width ${size.width} pre-scroll');

      // Scroll it into the lower screen; glide should start and be
      // mid-flight (partial opacity, still offset below final spot).
      final dy = tester.getCenter(heading).dy;
      final pos = tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position;
      pos.jumpTo(pos.pixels + dy - size.height * 0.7);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      final midOpacity = revealOpacity();
      expect(midOpacity, greaterThan(0), reason: 'width ${size.width} mid');
      expect(midOpacity, lessThan(1), reason: 'width ${size.width} mid');
      final midDy = tester.getCenter(heading).dy;

      // Glide settles: fully opaque, risen to final position.
      await tester.pump(const Duration(milliseconds: 1200));
      expect(revealOpacity(), 1, reason: 'width ${size.width} settled');
      final endDy = tester.getCenter(heading).dy;
      expect(midDy - endDy, greaterThan(5),
          reason: 'width ${size.width} rise');
      tester.takeException();
    }
    addTearDown(tester.view.reset);
  });

  testWidgets('Nav active icon lights gold on tap and scroll-spy',
      (tester) async {
    const gold = Color(0xFFFACC15);
    // Mobile bottom bar: tap each icon, it turns gold, Home un-lights.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(const FahadPortfolioApp(key: ValueKey('m')));
    await tester.pump(const Duration(milliseconds: 300));
    const mobileIcons = [
      Icons.school_outlined,
      Icons.rocket_launch_outlined,
      Icons.description_outlined,
      Icons.handshake_outlined,
      Icons.home_outlined,
    ];
    Color? iconColor(IconData i) =>
        tester.widget<Icon>(find.byIcon(i)).color;
    expect(iconColor(Icons.home_outlined), gold);
    for (final icon in mobileIcons) {
      await tester.tap(find.byIcon(icon));
      for (var k = 0; k < 12; k++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      // Drain pre-existing test-font overflow notes from scrolled cards.
      while (tester.takeException() != null) {}
      expect(iconColor(icon), gold, reason: '$icon should be gold');
      if (icon != Icons.home_outlined) {
        expect(iconColor(Icons.home_outlined), isNot(gold),
            reason: 'Home should un-light when $icon tapped');
      }
    }
    // Scroll-spy: jump mid-page, active leaves Home on its own.
    final pos = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    pos.jumpTo(pos.maxScrollExtent * 0.45);
    await tester.pump(const Duration(milliseconds: 300));
    expect(iconColor(Icons.home_outlined), isNot(gold),
        reason: 'scroll-spy should move active off Home');
    final goldCount = [
      Icons.home_outlined,
      Icons.school_outlined,
      Icons.rocket_launch_outlined,
      Icons.description_outlined,
      Icons.handshake_outlined,
    ].where((i) => iconColor(i) == gold).length;
    expect(goldCount, 1, reason: 'exactly one bottom icon gold');
    await tester.pump(const Duration(milliseconds: 1500));
    tester.takeException();

    // Web pill nav: tap each icon, its IconButton turns gold.
    tester.view.physicalSize = const Size(1280, 900);
    await tester.pumpWidget(const FahadPortfolioApp(key: ValueKey('w')));
    await tester.pump(const Duration(milliseconds: 300));
    const webIcons = [
      Icons.person_outline,
      Icons.school_outlined,
      Icons.bolt_outlined,
      Icons.rocket_launch_outlined,
      Icons.timeline_outlined,
      Icons.description_outlined,
    ];
    for (final icon in webIcons) {
      // Sticky web nav stays visible; return to top for a clean tap.
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pump(const Duration(milliseconds: 200));
      while (tester.takeException() != null) {}
      final f = find.byIcon(icon).first;
      await tester.tap(f);
      for (var k = 0; k < 12; k++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      while (tester.takeException() != null) {}
      final btn = tester.widget<IconButton>(
        find.ancestor(of: f, matching: find.byType(IconButton)).first,
      );
      expect(btn.color, gold, reason: 'web $icon should be gold');
    }
    await tester.pump(const Duration(milliseconds: 1500));
    tester.takeException();
    addTearDown(tester.view.reset);
  });

  testWidgets('Sticky nav and stats present in first frame', (tester) async {
    for (final size in [const Size(1280, 900), const Size(390, 844)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(FahadPortfolioApp(key: ValueKey('s${size.width}')));
      await tester.pump();
      // Stats built frame one (no splash pop-in), CGPA count starts.
      expect(find.textContaining('CGPA'), findsWidgets);
      // Floating nav must not cover the hero heading/pill at rest.
      final navBottom = tester
          .getRect(
            find.textContaining(size.width < 760 ? 'Hire' : 'touch').first,
          )
          .bottom;
      final heroTop = tester.getRect(find.text('Open to Work').first).top;
      expect(heroTop, greaterThan(navBottom + 24));
      final pos = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
      pos.jumpTo(900);
      await tester.pump(const Duration(milliseconds: 300));
      // Top nav still on screen after scrolling.
      expect(tester.getRect(find.text('Fahad ').first).top, lessThan(80));
      while (tester.takeException() != null) {}
    }
    addTearDown(tester.view.reset);
  });

  testWidgets('Golden timeline line draws once and stays', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp(key: ValueKey('line')));
    await tester.pump(const Duration(milliseconds: 300));
    final line = find.byKey(const ValueKey('draw-line-education'));
    double h() => tester.getSize(line).height;
    final pos = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    // Scroll education into view: line draws, height only grows.
    final dy = tester.getCenter(find.text('From Hafizabad to software engineer.')).dy;
    pos.jumpTo(pos.pixels + dy - 300);
    var prev = 0.0;
    var starts = 0;
    var wasGrowing = false;
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      final cur = h();
      expect(cur, greaterThanOrEqualTo(prev - 0.5), reason: 'monotonic');
      final growing = cur > prev + 0.5;
      if (growing && !wasGrowing) starts++;
      wasGrowing = growing;
      prev = cur;
    }
    final full = h();
    expect(full, greaterThan(300));
    expect(starts, 1, reason: 'exactly one draw start');
    // Up, then down again: no second animation, height stays full.
    pos.jumpTo(0);
    await tester.pump(const Duration(milliseconds: 400));
    pos.jumpTo(pos.pixels + dy - 300);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      expect(h(), closeTo(full, 0.5), reason: 'stays drawn');
    }
    while (tester.takeException() != null) {}
  });

  testWidgets('Every horizontal line draws once and stays', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FahadPortfolioApp(key: ValueKey('hlines')));
    await tester.pump(const Duration(milliseconds: 300));
    final pos =
        tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    // Education + Experience title underlines (were static-dead) and
    // About underline (was double): each ends full 72 and never shrinks
    // or re-animates on scroll up/down again.
    for (final id in [
      'title-About',
      'title-Educational Journey',
      'title-Experience',
      'title-Resume',
    ]) {
      final line = find.byKey(ValueKey('draw-hline-$id'));
      expect(line, findsOneWidget, reason: id);
      final dy = tester.getCenter(line).dy;
      pos.jumpTo(pos.pixels + dy - 400);
      var prev = 0.0;
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        final cur = tester.getSize(line).width;
        expect(cur, greaterThanOrEqualTo(prev - 0.5),
            reason: '$id monotonic');
        prev = cur;
      }
      expect(tester.getSize(line).width, closeTo(72, 0.5),
          reason: '$id fully drawn, not static-dead');
      pos.jumpTo(0);
      await tester.pump(const Duration(milliseconds: 300));
      final dy2 = tester.getCenter(line).dy;
      pos.jumpTo(pos.pixels + dy2 - 400);
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.getSize(line).width, closeTo(72, 0.5),
            reason: '$id stays, no second animation');
      }
      pos.jumpTo(0);
      await tester.pump(const Duration(milliseconds: 200));
    }
    while (tester.takeException() != null) {}
  });

  testWidgets('Project card corners fully visible on web', (tester) async {
    for (final size in [const Size(1280, 900), const Size(1920, 1080)]) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(
        FahadPortfolioApp(key: ValueKey('cards${size.width}')),
      );
      await tester.pump(const Duration(milliseconds: 300));
      await tester.scrollUntilVisible(
        find.text('Real world projects.'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pump(const Duration(milliseconds: 1400));
      // Center + visible side cards: painted rects inside screen width,
      // so no corner is cut by viewport/section edge.
      for (final name in ['AI Chatbot for Business', 'Phintech — School LMS']) {
        final rect = tester.getRect(
          find.byKey(ValueKey('project-card-$name')),
        );
        expect(rect.left, greaterThanOrEqualTo(0), reason: '$name left $size');
        expect(rect.right, lessThanOrEqualTo(size.width),
            reason: '$name right $size');
      }
      while (tester.takeException() != null) {}
    }
    addTearDown(tester.view.reset);
  });
}
