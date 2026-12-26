import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_decorations.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';

class JoudDishItem {
  const JoudDishItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.distance,
    required this.deliveryFee,
    this.oldPrice,
    this.discount,
    this.onPressed,
  });

  final String name;
  final String category;
  final String description;
  final String imagePath;
  final String price;
  final String distance;
  final String deliveryFee;
  final String? oldPrice;
  final String? discount;
  final VoidCallback? onPressed;
}

class JoudHomeDishes extends StatelessWidget {
  const JoudHomeDishes({super.key, required this.items});

  final List<JoudDishItem> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: JoudHomeDimensions.cardSpacing,
      children: [
        for (final item in items) Expanded(child: _DishCard(item: item)),
      ],
    );
  }
}

class _DishCard extends StatelessWidget {
  const _DishCard({required this.item});

  final JoudDishItem item;

  @override
  Widget build(BuildContext context) {
    final oldPrice = item.oldPrice;
    final discount = item.discount;

    return GestureDetector(
      onTap: item.onPressed,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            margin: const EdgeInsets.only(
              top: JoudHomeDimensions.dishCardTopOffset,
            ),
            padding: const EdgeInsets.fromLTRB(
              JoudHomeDimensions.dishCardPadding,
              JoudHomeDimensions.dishCardTopPadding,
              JoudHomeDimensions.dishCardPadding,
              JoudHomeDimensions.dishCardPadding,
            ),
            decoration: JoudHomeDecorations.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: JoudHomeTextStyles.itemName,
                          ),
                          Text(
                            item.category,
                            style: JoudHomeTextStyles.caption,
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        _PriceText(value: item.price, style: JoudHomeTextStyles.itemName),
                        if (oldPrice != null)
                          _PriceText(value: oldPrice, style: JoudHomeTextStyles.oldPrice)
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: JoudHomeDimensions.smallSpacing),
                Text(
                  item.description,
                  maxLines: JoudHomeDimensions.dishDescriptionMaxLines,
                  overflow: TextOverflow.ellipsis,
                  style: JoudHomeTextStyles.cardBody,
                ),
                const SizedBox(height: JoudHomeDimensions.mediumSpacing),
                Row(
                  children: [
                    const Icon(
                      JoudHomeIcons.distance,
                      color: AppColors.subtitle,
                      size: JoudHomeDimensions.smallIconSize,
                    ),
                    Text(item.distance, style: JoudHomeTextStyles.caption),
                    const Spacer(),
                    const Icon(
                      JoudHomeIcons.deliveryFee,
                      color: AppColors.subtitle,
                      size: JoudHomeDimensions.smallIconSize,
                    ),
                    _PriceText(value: item.deliveryFee, style: JoudHomeTextStyles.caption),
                  ],
                ),
              ],
            ),
          ),
          Image.asset(
            item.imagePath,
            width: JoudHomeDimensions.dishImageSize,
            height: JoudHomeDimensions.dishImageSize,
            fit: BoxFit.contain,
          ),
          if (discount != null)
            PositionedDirectional(
              end: JoudHomeDimensions.dishCardPadding,
              top: JoudHomeDimensions.discountBadgeTop,
              child: Container(
                padding: const EdgeInsets.all(
                  JoudHomeDimensions.discountBadgePadding,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.joudPrimary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  discount,
                  textDirection: TextDirection.ltr,
                  style: JoudHomeTextStyles.discountBadge,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PriceText extends StatelessWidget {
  const _PriceText({required this.value, required this.style});

  final String value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.ltr,
      spacing: JoudHomeDimensions.smallSpacing,
      children: [
        SvgPicture.asset(
          JoudAssets.riyal,
          height: JoudHomeDimensions.currencyIconSize,
          colorFilter: ColorFilter.mode(style.color!, BlendMode.srcIn),
        ),
        Text(value, style: style),
      ],
    );
  }
}