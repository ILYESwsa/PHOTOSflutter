import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../data/demo_photo_source.dart';
import '../models/photo_item.dart';
import '../widgets/gallery_background.dart';
import '../widgets/photo_grid_tile.dart';
import 'albums_page.dart';
import 'photo_viewer_page.dart';

class GalleryHomePage extends StatefulWidget {
  const GalleryHomePage({super.key});

  @override
  State<GalleryHomePage> createState() => _GalleryHomePageState();
}

class _GalleryHomePageState extends State<GalleryHomePage> {
  late List<GlassPhotoItem> _photos = DemoPhotoSource.generate();
  int _tabIndex = 0;

  bool _selecting = false;
  final Set<String> _selectedIds = {};

  Map<DateTime, List<GlassPhotoItem>> get _grouped =>
      DemoPhotoSource.groupByDay(_photos);

  void _toggleFavorite(String id) {
    setState(() {
      _photos = _photos
          .map((p) => p.id == id ? p.copyWith(isFavorite: !p.isFavorite) : p)
          .toList();
    });
  }

  void _enterSelection(String id) {
    setState(() {
      _selecting = true;
      _selectedIds.add(id);
    });
  }

  void _toggleSelected(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
        if (_selectedIds.isEmpty) _selecting = false;
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _cancelSelection() {
    setState(() {
      _selecting = false;
      _selectedIds.clear();
    });
  }

  void _deleteSelected() {
    setState(() {
      _photos = _photos.where((p) => !_selectedIds.contains(p.id)).toList();
      _selecting = false;
      _selectedIds.clear();
    });
  }

  void _openPhoto(GlassPhotoItem photo) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        pageBuilder: (_, __, ___) => PhotoViewerPage(
          photos: _photos,
          initialIndex: _photos.indexOf(photo),
          onToggleFavorite: _toggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = _grouped.keys.toList();
    final coverPhoto = _photos.isNotEmpty ? _photos.first.assetPath : null;

    return GlassScaffold(
      background: GalleryBackground(assetPath: coverPhoto),
      statusBarStyle: GlassStatusBarStyle.auto,
      contentAwareBrightness: true,
      appBar: GlassAppBar(
        title: Text(
          _selecting ? '${_selectedIds.length} Selected' : 'Photos',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        leading: _selecting
            ? GlassButton(
                icon: const Icon(CupertinoIcons.xmark),
                onTap: _cancelSelection,
                width: 40,
                height: 40,
                iconSize: 18,
              )
            : null,
        actions: [
          if (_selecting)
            GlassIconButton(
              icon: const Icon(CupertinoIcons.trash),
              onPressed: _selectedIds.isEmpty ? null : _deleteSelected,
            )
          else
            GlassIconButton(
              icon: const Icon(CupertinoIcons.search),
              onPressed: () {},
            ),
        ],
      ),
      bottomBar: _selecting
          ? null
          : GlassTabBar.bottom(
              selectedIndex: _tabIndex,
              onTabSelected: (i) {
                setState(() => _tabIndex = i);
                if (i == 1) {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AlbumsPage()),
                  );
                  // Snap the tab bar back to "Photos" once the push settles,
                  // since Albums is presented as its own screen.
                  Future.delayed(const Duration(milliseconds: 300), () {
                    if (mounted) setState(() => _tabIndex = 0);
                  });
                }
              },
              tabs: const [
                GlassTab(icon: Icon(CupertinoIcons.photo_fill), label: 'Photos'),
                GlassTab(icon: Icon(CupertinoIcons.square_stack_fill), label: 'Albums'),
                GlassTab(icon: Icon(CupertinoIcons.heart_fill), label: 'Favorites'),
              ],
              adaptiveBrightness: true,
            ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          for (final day in days) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  _formatDay(day),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    shadows: [Shadow(blurRadius: 8, color: Colors.black87)],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final photo = _grouped[day]![i];
                    final selected = _selectedIds.contains(photo.id);
                    return PhotoGridTile(
                      photo: photo,
                      selected: selected,
                      onTap: () {
                        if (_selecting) {
                          _toggleSelected(photo.id);
                        } else {
                          _openPhoto(photo);
                        }
                      },
                      onLongPress: () {
                        if (!_selecting) _enterSelection(photo.id);
                      },
                    );
                  },
                  childCount: _grouped[day]!.length,
                ),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  String _formatDay(DateTime day) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    if (day == today) return 'Today';
    if (day == yesterday) return 'Yesterday';
    return DateFormat('EEEE, MMMM d').format(day);
  }
}
