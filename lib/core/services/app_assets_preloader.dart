import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/khayati/presentation/managers/khayati_assets.dart';

abstract final class AppAssetsPreloader {
  static Future<void> load() async {
    const svgLogos = [KhayatiAssets.khayatiLogo, JoudAssets.joudLogo];

    for (final assetPath in svgLogos) {
      final loader = SvgAssetLoader(assetPath);
      await svg.cache.putIfAbsent(
        loader.cacheKey(null),
        () => loader.loadBytes(null),
      );
    }
  }
}
