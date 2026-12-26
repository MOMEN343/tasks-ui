import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';

class JoudHomeMapBanner extends StatelessWidget {
  const JoudHomeMapBanner({super.key, this.onDiscover});

  final VoidCallback? onDiscover;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(JoudHomeDimensions.bannerPadding),
      decoration: const BoxDecoration(
        color: AppColors.joudBannerBackground,
        borderRadius: BorderRadius.all(
          Radius.circular(JoudHomeDimensions.cardRadius),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            JoudStrings.dishesMapTitle,
            style: JoudHomeTextStyles.bannerTitle,
          ),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      JoudStrings.dishesMapDescription,
                      style: JoudHomeTextStyles.bannerDescription,
                    ),
                    const SizedBox(height: JoudHomeDimensions.mediumSpacing),
                    FilledButton(
                      onPressed: onDiscover,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.joudPrimary,
                        disabledBackgroundColor: AppColors.joudPrimary,
                        disabledForegroundColor: AppColors.white,
                        minimumSize: const Size.fromHeight(
                          JoudHomeDimensions.buttonHeight,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.standard,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(JoudHomeDimensions.buttonRadius),
                          ),
                        ),
                      ),
                      child: const Text(
                        JoudStrings.discoverNow,
                        style: JoudHomeTextStyles.button,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: JoudHomeDimensions.mediumSpacing),
              SvgPicture.asset(
                JoudAssets.discoverIcon,
                width: JoudHomeDimensions.bannerImageWidth,
                height: JoudHomeDimensions.bannerImageHeight,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
