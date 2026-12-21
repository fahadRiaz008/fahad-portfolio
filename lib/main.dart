import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'molten_gold_home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Decode the hero photo BEFORE the first frame (the HTML splash covers
  // this), so the ring + pic are already moving when the splash fades —
  // no empty-ring lag. Timeout so a slow asset can never hang startup.
  // Exact same ResizeImage key as the hero Image.asset(cacheWidth: 400),
  // otherwise the display decode is a different cache entry and the pic
  // decodes again after the splash (first-draw lag).
  final stream = const ResizeImage(
    AssetImage('assets/images/profile.webp'),
    width: 400,
  ).resolve(ImageConfiguration.empty);
  final decoded = Completer<void>();
  final listener = ImageStreamListener(
    (_, __) {
      if (!decoded.isCompleted) decoded.complete();
    },
    onError: (_, __) {
      if (!decoded.isCompleted) decoded.complete();
    },
  );
  stream.addListener(listener);
  await decoded.future.timeout(
    const Duration(milliseconds: 900),
    onTimeout: () {},
  );
  stream.removeListener(listener);
  runApp(const FahadPortfolioApp());
}

class FahadPortfolioApp extends StatelessWidget {
  const FahadPortfolioApp({super.key, this.initialRoute});
  final String? initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fahad Riaz | Software Engineer & Mobile App Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A08),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFACC15),
          secondary: Color(0xFFD97706),
          surface: Color(0xFF14100A),
        ),
        useMaterial3: true,
      ),
      scrollBehavior: const AppScrollBehavior(),
      initialRoute: initialRoute ?? Uri.base.path,
      onGenerateRoute: (settings) {
        final slug = RegExp(
          r'^/projects/(phintech|inventory|messmaster|chatflow|ai-chatbot)/?$',
        ).firstMatch(settings.name ?? '')?.group(1);
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => MoltenGoldHome(initialProject: slug),
        );
      },
    );
  }
}

class AppScrollBehavior extends MaterialScrollBehavior {
  const AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}
