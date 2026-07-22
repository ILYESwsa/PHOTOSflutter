import 'dart:ui';

import 'package:flutter/material.dart';

/// A dimmed, blurred backdrop image.
///
/// `GlassScaffold`/`GlassPage` refract and sample whatever sits behind them,
/// so glass surfaces need *something* with texture/contrast to read against.
/// A near-black scrim keeps photo thumbnails readable in the grid while still
/// giving the glass bars something to pick up tonally.
class GalleryBackground extends StatelessWidget {
  const GalleryBackground({super.key, this.assetPath});

  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (assetPath != null)
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
            child: Image.asset(
              assetPath!,
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.35),
              colorBlendMode: BlendMode.darken,
            ),
          )
        else
          Container(color: Colors.black),
        // Base scrim so text/glass content always has contrast, even over
        // a bright photo.
        Container(color: Colors.black.withValues(alpha: 0.45)),
      ],
    );
  }
}
