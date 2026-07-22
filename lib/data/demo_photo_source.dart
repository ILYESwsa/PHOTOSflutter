import '../models/photo_item.dart';

/// Generates a deterministic set of demo photos so the gallery is fully
/// browsable without device photo-library permissions wired up.
///
/// Swap this out for a real `photo_manager`-backed repository once you're
/// ready to pull actual device photos — see `lib/data/README.md` for the
/// integration note left in this starter.
class DemoPhotoSource {
  DemoPhotoSource._();

  static final List<GlassAlbum> albums = [
    const GlassAlbum(
      id: 'camera',
      title: 'Camera',
      coverAssetPath: 'assets/photos/demo_01.jpg',
      itemCount: 18,
    ),
    const GlassAlbum(
      id: 'screenshots',
      title: 'Screenshots',
      coverAssetPath: 'assets/photos/demo_04.jpg',
      itemCount: 7,
    ),
    const GlassAlbum(
      id: 'favorites',
      title: 'Favorites',
      coverAssetPath: 'assets/photos/demo_02.jpg',
      itemCount: 5,
    ),
  ];

  /// 24 demo items spread across the last 30 days, cycling through a small
  /// set of bundled placeholder images (see assets/photos/README.md).
  static List<GlassPhotoItem> generate() {
    final now = DateTime.now();
    return List.generate(24, (i) {
      final daysAgo = (i * 27) % 30;
      final assetIndex = (i % 6) + 1;
      return GlassPhotoItem(
        id: 'demo_$i',
        assetPath:
            'assets/photos/demo_${assetIndex.toString().padLeft(2, '0')}.jpg',
        dateTaken: now.subtract(Duration(days: daysAgo, hours: i)),
        isVideo: i % 9 == 0,
        isFavorite: i % 5 == 0,
        albumId: i % 4 == 0 ? 'screenshots' : 'camera',
        widthPx: i.isEven ? 1080 : 1440,
        heightPx: i.isEven ? 1440 : 1080,
      );
    });
  }

  /// Groups items by calendar day, newest first — the standard Google
  /// Photos-style section layout.
  static Map<DateTime, List<GlassPhotoItem>> groupByDay(
    List<GlassPhotoItem> items,
  ) {
    final map = <DateTime, List<GlassPhotoItem>>{};
    final sorted = [...items]
      ..sort((a, b) => b.dateTaken.compareTo(a.dateTaken));
    for (final item in sorted) {
      final day = DateTime(
        item.dateTaken.year,
        item.dateTaken.month,
        item.dateTaken.day,
      );
      map.putIfAbsent(day, () => []).add(item);
    }
    return map;
  }
}
