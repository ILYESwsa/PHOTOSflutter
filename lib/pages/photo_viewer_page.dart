import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../models/photo_item.dart';

class PhotoViewerPage extends StatefulWidget {
  const PhotoViewerPage({
    super.key,
    required this.photos,
    required this.initialIndex,
    required this.onToggleFavorite,
  });

  final List<GlassPhotoItem> photos;
  final int initialIndex;
  final ValueChanged<String> onToggleFavorite;

  @override
  State<PhotoViewerPage> createState() => _PhotoViewerPageState();
}

class _PhotoViewerPageState extends State<PhotoViewerPage> {
  late final PageController _controller =
      PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;
  bool _chromeVisible = true;

  GlassPhotoItem get _current => widget.photos[_index];

  void _toggleChrome() => setState(() => _chromeVisible = !_chromeVisible);

  void _showInfo() {
    GlassModalSheet.show(
      context: context,
      initialState: GlassSheetState.half,
      halfSize: 0.4,
      builder: (context) => _PhotoInfoSheet(photo: _current),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassPage(
      background: Container(color: Colors.black),
      statusBarStyle:
          _chromeVisible ? GlassStatusBarStyle.light : GlassStatusBarStyle.none,
      edgeToEdge: true,
      child: Scaffold(
        backgroundColor: Colors.black,
        extendBody: true,
        body: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: widget.photos.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) {
                final photo = widget.photos[i];
                return GestureDetector(
                  onTap: _toggleChrome,
                  child: Center(
                    child: Hero(
                      tag: 'photo-${photo.id}',
                      child: InteractiveViewer(
                        maxScale: 4,
                        child: Image.asset(photo.assetPath, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                );
              },
            ),
            if (_chromeVisible)
              SafeArea(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: GlassIconButton(
                      icon: const Icon(CupertinoIcons.xmark),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                ),
              ),
            if (_chromeVisible)
              Positioned(
                left: 12,
                right: 12,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: GlassToolbar(
                    children: [
                      GlassIconButton(
                        icon: const Icon(CupertinoIcons.share),
                        onPressed: () {},
                      ),
                      GlassIconButton(
                        icon: Icon(
                          _current.isFavorite
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                          color: _current.isFavorite
                              ? Colors.redAccent
                              : Colors.white,
                        ),
                        onPressed: () => setState(
                          () => widget.onToggleFavorite(_current.id),
                        ),
                      ),
                      GlassIconButton(
                        icon: const Icon(CupertinoIcons.info_circle),
                        onPressed: _showInfo,
                      ),
                      GlassIconButton(
                        icon: const Icon(CupertinoIcons.trash),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PhotoInfoSheet extends StatelessWidget {
  const _PhotoInfoSheet({required this.photo});

  final GlassPhotoItem photo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            DateFormat('EEEE, MMMM d, y  •  h:mm a').format(photo.dateTaken),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _InfoRow(
            icon: CupertinoIcons.photo,
            label: '${photo.widthPx} × ${photo.heightPx}',
          ),
          _InfoRow(
            icon: CupertinoIcons.folder,
            label: photo.albumId ?? 'Camera',
          ),
          if (photo.isVideo)
            const _InfoRow(icon: CupertinoIcons.video_camera, label: 'Video'),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
