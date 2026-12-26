import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_header.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_chefs.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_dishes.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_kitchens.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_map_banner.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_section_header.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_order_tracking.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_quick_actions.dart';

class JoudHomeScreen extends StatelessWidget {
  final List<JoudKitchenItem> kitchens;
  final List<JoudChefItem> chefs;
  final List<JoudDishItem> bestDishes;
  final List<JoudDishItem> discountDishes;
  final VoidCallback? onDiscoverPressed;
  final VoidCallback? onMoreChefsPressed;
  final VoidCallback? onMoreDishesPressed;
  final VoidCallback? onMoreDiscountsPressed;
  final String userName;
  final String pointsText;
  final String readyDescription;
  final String customDescription;
  final String readyActionLabel;
  final String customActionLabel;
  final ImageProvider? profileImage;

  final VoidCallback? onLocationPressed;
  final VoidCallback? onNotificationsPressed;
  final VoidCallback? onPointsPressed;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onFilterPressed;
  final VoidCallback? onReadyPressed;
  final VoidCallback? onCustomPressed;

  final String orderNumber;
  final String orderDateTime;
  const JoudHomeScreen({
    super.key,
    required this.kitchens,
    required this.chefs,
    required this.bestDishes,
    required this.discountDishes,
    this.onDiscoverPressed,
    this.onMoreChefsPressed,
    this.onMoreDishesPressed,
    this.onMoreDiscountsPressed,
    required this.userName,
    required this.pointsText,
    required this.readyDescription,
    required this.customDescription,
    required this.readyActionLabel,
    required this.customActionLabel,
    this.profileImage,
    this.onLocationPressed,
    this.onNotificationsPressed,
    this.onPointsPressed,
    this.onSearchChanged,
    this.onSearchPressed,
    this.onFilterPressed,
    this.onReadyPressed,
    this.onCustomPressed,
    required this.orderNumber,
    required this.orderDateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Column(
            children: [
              JoudHomeHeader(
                userName: userName,
                pointsText: pointsText,
                profileImage: profileImage,
                onLocationPressed: onLocationPressed,
                onNotificationsPressed: onNotificationsPressed,
                onPointsPressed: onPointsPressed,
                onSearchChanged: onSearchChanged,
                onSearchPressed: onSearchPressed,
                onFilterPressed: onFilterPressed,
              ),
              Transform.translate(
                offset: const Offset(
                  0,
                  -JoudHomeDimensions.quickActionsFloatingOffset,
                ),
                child: JoudHomeQuickActions(
                  readyDescription: readyDescription,
                  customDescription: customDescription,
                  readyActionLabel: readyActionLabel,
                  customActionLabel: customActionLabel,
                  onReadyPressed: onReadyPressed,
                  onCustomPressed: onCustomPressed,
                ),
              ),

              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeOrderTracking(
                orderNumber: orderNumber,
                orderDateTime: orderDateTime,
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: JoudHomeMapBanner(onDiscover: onDiscoverPressed),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      JoudStrings.kitchens,
                      style: JoudHomeTextStyles.sectionTitle,
                    ),
                    const SizedBox(
                      height: JoudHomeDimensions.sectionHeaderSpacing,
                    ),
                    JoudHomeKitchens(items: kitchens),
                  ],
                ),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    JoudHomeSectionHeader(
                      title: JoudStrings.topChefs,
                      onSeeMore: onMoreChefsPressed,
                    ),
                    const SizedBox(
                      height: JoudHomeDimensions.sectionHeaderSpacing,
                    ),
                    JoudHomeChefs(items: chefs),
                  ],
                ),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    JoudHomeSectionHeader(
                      title: JoudStrings.bestDishes,
                      onSeeMore: onMoreDishesPressed,
                    ),
                    const SizedBox(
                      height: JoudHomeDimensions.sectionHeaderSpacing,
                    ),
                    JoudHomeDishes(items: bestDishes),
                  ],
                ),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    JoudHomeSectionHeader(
                      title: JoudStrings.joudDiscounts,
                      onSeeMore: onMoreDiscountsPressed,
                    ),
                    const SizedBox(
                      height: JoudHomeDimensions.sectionHeaderSpacing,
                    ),
                    JoudHomeDishes(items: discountDishes),
                  ],
                ),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
            ],
          ),
        ),
      ),
    );
  }
}
