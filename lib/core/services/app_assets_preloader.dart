import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';

abstract final class AppAssetsPreloader {
  static Future<void> load() async {
    final loader = SvgAssetLoader(KhayatiAssets.khayatiLogo);

    await svg.cache.putIfAbsent(
      loader.cacheKey(null),
      () => loader.loadBytes(null),
    );
  }
}