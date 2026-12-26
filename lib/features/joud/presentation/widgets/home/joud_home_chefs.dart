import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_decorations.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudChefItem {
  const JoudChefItem({
    required this.name,
    required this.specialty,
    required this.badge,
    required this.rating,
    required this.imagePath,
    required this.dishName,
    required this.dishCategory,
    required this.dishImagePath,
    this.onPressed,
  });

  final String name;
  final String specialty;
  final String badge;
  final String rating;
  final String imagePath;
  final String dishName;
  final String dishCategory;
  final String dishImagePath;
  final VoidCallback? onPressed;
}

class JoudHomeChefs extends StatelessWidget {
  const JoudHomeChefs({super.key, required this.items});

  final List<JoudChefItem> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: JoudHomeDimensions.cardSpacing,
      children: [
        for (final item in items) Expanded(child: _ChefCard(item: item)),
      ],
    );
  }
}

class _ChefCard extends StatelessWidget {
  const _ChefCard({required this.item});

  final JoudChefItem item;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(
            top: JoudHomeDimensions.chefCardTopOffset,
          ),
          padding: const EdgeInsets.fromLTRB(
            JoudHomeDimensions.chefCardPadding,
            JoudHomeDimensions.chefCardTopPadding,
            JoudHomeDimensions.chefCardPadding,
            JoudHomeDimensions.chefCardPadding,
          ),
          decoration: JoudHomeDecorations.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: JoudHomeTextStyles.itemName,
                    ),
                  ),
                  const Icon(
                    JoudHomeIcons.chefBadge,
                    color: AppColors.joudPrimary,
                    size: JoudHomeDimensions.smallIconSize,
                  ),
                  Text(item.badge, style: JoudHomeTextStyles.actionLink),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.specialty,
                      style: JoudHomeTextStyles.caption,
                    ),
                  ),
                  const Icon(
                    JoudHomeIcons.rating,
                    color: AppColors.ratingStar,
                    size: JoudHomeDimensions.smallIconSize,
                  ),
                  Text(
                    item.rating,
                    textDirection: TextDirection.ltr,
                    style: JoudHomeTextStyles.caption,
                  ),
                ],
              ),
              const SizedBox(height: JoudHomeDimensions.mediumSpacing),
              const Text(
                JoudStrings.chefDishes,
                style: JoudHomeTextStyles.cardBody,
              ),
              const SizedBox(height: JoudHomeDimensions.smallSpacing),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.dishName,
                          style: JoudHomeTextStyles.actionLink,
                        ),
                        Text(
                          item.dishCategory,
                          style: JoudHomeTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    item.dishImagePath,
                    width: JoudHomeDimensions.chefDishImageSize,
                    height: JoudHomeDimensions.chefDishImageSize,
                  ),
                ],
              ),
              const SizedBox(height: JoudHomeDimensions.mediumSpacing),
              OutlinedButton(
                onPressed: item.onPressed,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.joudPrimary,
                  disabledForegroundColor: AppColors.joudPrimary,
                  side: const BorderSide(color: AppColors.joudPrimary),
                  minimumSize: const Size.fromHeight(
                    JoudHomeDimensions.buttonHeight,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(JoudHomeDimensions.buttonRadius),
                    ),
                  ),
                ),
                child: const Text(
                  JoudStrings.viewDetails,
                  style: JoudHomeTextStyles.button,
                ),
              ),
            ],
          ),
        ),
        Image.asset(
          item.imagePath,
          height: JoudHomeDimensions.chefImageHeight,
          fit: BoxFit.contain,
        ),
        Positioned(
          top: JoudHomeDimensions.chefWhiteWaveTop,
          left: 0,
          right: 0,
          height: JoudHomeDimensions.chefWaveHeight,
          child: SvgPicture.asset(JoudAssets.chefWaveFill, fit: BoxFit.fill),
        ),
        Positioned(
          top: JoudHomeDimensions.chefWaveTop,
          left: 0,
          right: 0,
          height: JoudHomeDimensions.chefWaveHeight,
          child: SvgPicture.asset(JoudAssets.chefWave, fit: BoxFit.fill),
        ),
      ],
    );
  }
}
