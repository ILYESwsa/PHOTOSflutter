import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import 'pages/gallery_home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Pre-warms shaders — avoids the white-flash on first glass render and
  // compiles the Impeller pipeline ahead of first use.
  await LiquidGlassWidgets.initialize();

  runApp(
    LiquidGlassWidgets.wrap(
      // Per-device benchmarking: falls back to `minimal` on slow hardware,
      // steps up to `premium` automatically on fast devices. Good default
      // for a scroll-heavy grid like a photo gallery.
      adaptiveQuality: true,
      theme: GlassThemeData(
        light: GlassThemeVariant(
          settings: GlassThemeSettings(thickness: 30, blur: 8),
          quality: GlassQuality.standard,
        ),
        dark: GlassThemeVariant(
          settings: GlassThemeSettings(thickness: 36, blur: 10),
          quality: GlassQuality.standard,
        ),
      ),
      child: const GlassPhotosApp(),
    ),
  );
}

class GlassPhotosApp extends StatelessWidget {
  const GlassPhotosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Glass Photos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: '.SF Pro Text',
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: '.SF Pro Text',
      ),
      themeMode: ThemeMode.dark,
      home: const GalleryHomePage(),
    );
  }
}
