import 'package:flutter/material.dart';

/// The backdrop that glass surfaces sample and refract against.
///
/// Important: this must stay **sharp and high-contrast** — `GlassScaffold`
/// and other glass widgets do their own blur/tint/refraction internally.
/// Pre-blurring or pre-darkening the background here removes the exact
/// texture and contrast the shader needs, and the glass effect becomes
/// invisible (this was the bug in the previous version of this widget).
class GalleryBackground extends StatelessWidget {
  const GalleryBackground({super.key, this.assetPath});

  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    if (assetPath == null) {
      // Fallback gradient still needs contrast/variation — a flat color
      // gives glass nothing to refract.
      return const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1C1C2E), Color(0xFF3A2E5C), Color(0xFF17324D)],
          ),
        ),
      );
    }
    return Image.asset(
      assetPath!,
      fit: BoxFit.cover,
    );
  }
}
