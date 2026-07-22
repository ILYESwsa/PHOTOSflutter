# Glass Photos

A Google Photos-style gallery app built entirely with
[`liquid_glass_widgets`](https://github.com/sdegenaar/liquid_glass_widgets) —
Apple's iOS 26 Liquid Glass design language, in Flutter.

## What's here

- **Day-grouped photo grid** (`GlassScaffold` + `GlassAppBar` + sliver grid)
- **Bottom tab navigation** (`GlassTabBar.bottom`) — Photos / Albums / Favorites
- **Album covers grid** (`GlassCard`)
- **Full-screen photo viewer** with pinch-zoom, swipe-between-photos, and a
  glass action bar (`GlassToolbar` + `GlassIconButton`)
- **Photo info sheet** (`GlassModalSheet.show`)
- **Multi-select mode** with a glass trash/cancel app bar

## Demo mode (default)

This starter ships with **6 generated placeholder photos** so it runs
immediately with `flutter pub get && flutter run` — no photo library
permissions, no device photos required. See `assets/photos/`.

## Wiring up real device photos

The `photo_manager` dependency is already in `pubspec.yaml` but not wired up
yet — `lib/data/demo_photo_source.dart` is the only thing standing between
"demo gradients" and "your actual camera roll." To switch over:

1. Add Android permissions to `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
   <uses-permission android:name="android.permission.READ_MEDIA_VIDEO" />
   ```
2. Replace `DemoPhotoSource.generate()` calls in
   `lib/pages/gallery_home_page.dart` with a `PhotoManager.requestPermissionExtend()`
   + `PhotoManager.getAssetPathList()` flow, mapping each `AssetEntity` to a
   `GlassPhotoItem` (use `AssetEntity.file` or `.thumbnailDataWithSize` instead
   of `assetPath` for the image source — swap `Image.asset` for `Image.file`
   or `Image.memory` in `PhotoGridTile` and `PhotoViewerPage` accordingly).
3. Everything else — grid, viewer, tabs, selection, favorites — works
   unchanged, since the UI layer only depends on the `GlassPhotoItem` model,
   not on where the bytes came from.

## Project structure

```
lib/
  main.dart                     # LiquidGlassWidgets.initialize() + wrap()
  models/photo_item.dart        # GlassPhotoItem, GlassAlbum
  data/demo_photo_source.dart   # swap this for a real photo_manager repo
  widgets/
    gallery_background.dart     # blurred backdrop for glass refraction
    photo_grid_tile.dart        # grid cell w/ favorite + video badges
  pages/
    gallery_home_page.dart      # main grid + tabs + selection mode
    albums_page.dart            # album cover grid
    photo_viewer_page.dart      # full-screen viewer + info sheet
```

## Requirements

- Flutter ≥ 3.41.0 (this repo's CI tracks the `stable` channel — see
  `.github/workflows/build.yml` — since `liquid_glass_widgets` requires a
  `meta` version newer than what 3.41.0 bundles)
- Android/iOS/macOS/Web/Windows/Linux all supported — same platform matrix
  as the underlying library

## Building an APK

```bash
flutter pub get
flutter build apk --release --split-per-abi
```

Or push to `main` / open a PR — `.github/workflows/build.yml` builds and
uploads per-ABI release APKs as workflow artifacts automatically.

## Credits

Built on [`liquid_glass_widgets`](https://pub.dev/packages/liquid_glass_widgets)
by [sdegenaar](https://github.com/sdegenaar), whose glass rendering pipeline
builds on [whynotmake-it](https://github.com/whynotmake-it)'s
[`liquid_glass_renderer`](https://github.com/whynotmake-it/flutter_liquid_glass).
