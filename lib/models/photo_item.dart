/// A single photo (or video) entry shown in the gallery grid.
///
/// [GlassPhotoItem] is intentionally source-agnostic: it can wrap a bundled
/// demo asset, a network URL, or (via [PhotoManagerAdapter], not included in
/// this starter) a real on-device asset. The gallery UI never needs to know
/// which.
class GlassPhotoItem {
  const GlassPhotoItem({
    required this.id,
    required this.assetPath,
    required this.dateTaken,
    this.isVideo = false,
    this.isFavorite = false,
    this.albumId,
    this.widthPx = 1080,
    this.heightPx = 1440,
  });

  /// Stable unique identifier (used for hero tags + favorite toggling).
  final String id;

  /// Path to the image — a bundled asset path in this starter
  /// (e.g. `assets/photos/sunset.jpg`).
  final String assetPath;

  final DateTime dateTaken;
  final bool isVideo;
  final bool isFavorite;
  final String? albumId;
  final int widthPx;
  final int heightPx;

  double get aspectRatio => widthPx / heightPx;

  GlassPhotoItem copyWith({bool? isFavorite}) => GlassPhotoItem(
        id: id,
        assetPath: assetPath,
        dateTaken: dateTaken,
        isVideo: isVideo,
        isFavorite: isFavorite ?? this.isFavorite,
        albumId: albumId,
        widthPx: widthPx,
        heightPx: heightPx,
      );
}

/// A named grouping of [GlassPhotoItem]s, e.g. "Camera", "Screenshots".
class GlassAlbum {
  const GlassAlbum({
    required this.id,
    required this.title,
    required this.coverAssetPath,
    required this.itemCount,
  });

  final String id;
  final String title;
  final String coverAssetPath;
  final int itemCount;
}
