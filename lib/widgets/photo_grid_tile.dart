import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../models/photo_item.dart';

class PhotoGridTile extends StatelessWidget {
  const PhotoGridTile({
    super.key,
    required this.photo,
    required this.onTap,
    required this.onLongPress,
    this.selected = false,
  });

  final GlassPhotoItem photo;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Hero(
        tag: 'photo-${photo.id}',
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                border: selected
                    ? Border.all(color: CupertinoColors.activeBlue, width: 3)
                    : null,
              ),
              child: Image.asset(
                photo.assetPath,
                fit: BoxFit.cover,
              ),
            ),
            if (photo.isVideo)
              const Positioned(
                right: 4,
                bottom: 4,
                child: Icon(
                  CupertinoIcons.play_circle_fill,
                  color: Colors.white,
                  size: 20,
                  shadows: [Shadow(blurRadius: 6, color: Colors.black54)],
                ),
              ),
            if (photo.isFavorite)
              const Positioned(
                left: 4,
                bottom: 4,
                child: Icon(
                  CupertinoIcons.heart_fill,
                  color: Colors.redAccent,
                  size: 16,
                  shadows: [Shadow(blurRadius: 6, color: Colors.black54)],
                ),
              ),
            if (selected)
              const Positioned(
                right: 4,
                top: 4,
                child: Icon(
                  CupertinoIcons.checkmark_circle_fill,
                  color: CupertinoColors.activeBlue,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
