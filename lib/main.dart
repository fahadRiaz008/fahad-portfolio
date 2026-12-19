import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'molten_gold_home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FahadPortfolioApp());
}

class FahadPortfolioApp extends StatelessWidget {
  const FahadPortfolioApp({super.key});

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
      home: const MoltenGoldHome(),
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
