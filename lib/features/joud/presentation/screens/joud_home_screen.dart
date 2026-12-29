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
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_section.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_section_header.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_order_tracking.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_quick_actions.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_home_actions.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_home_view_data.dart';

class JoudHomeScreen extends StatelessWidget {
  const JoudHomeScreen({
    super.key,
    required this.data,
    this.actions = const JoudHomeActions(),
  });

  final JoudHomeViewData data;
  final JoudHomeActions actions;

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
                userName: data.userName,
                pointsText: data.pointsText,
                profileImage: data.profileImage,
                onLocationPressed: actions.onLocationPressed,
                onNotificationsPressed: actions.onNotificationsPressed,
                onPointsPressed: actions.onPointsPressed,
                onSearchChanged: actions.onSearchChanged,
                onSearchPressed: actions.onSearchPressed,
                onFilterPressed: actions.onFilterPressed,
              ),
              Transform.translate(
                offset: const Offset(
                  0,
                  -JoudHomeDimensions.quickActionsFloatingOffset,
                ),
                child: JoudHomeQuickActions(
                  readyDescription: JoudStrings.readyDishesDescription,
                  customDescription: JoudStrings.customOrderDescription,
                  readyActionLabel: JoudStrings.readyDishesAction,
                  customActionLabel: JoudStrings.customOrderAction,
                  onReadyPressed: actions.onReadyPressed,
                  onCustomPressed: actions.onCustomPressed,
                ),
              ),

              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeOrderTracking(
                orderNumber: data.orderNumber,
                orderDateTime: data.orderDateTime,
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.horizontalPadding,
                ),
                child: JoudHomeMapBanner(onDiscover: actions.onDiscoverPressed),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeSection(
                header: Text(
                  JoudStrings.kitchens,
                  style: JoudHomeTextStyles.sectionTitle,
                ),
                child: JoudHomeKitchens(items: data.kitchens),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeSection(
                header: JoudHomeSectionHeader(
                  title: JoudStrings.topChefs,
                  onSeeMore: actions.onMoreChefsPressed,
                ),
                child: JoudHomeChefs(items: data.chefs),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeSection(
                header: JoudHomeSectionHeader(
                  title: JoudStrings.bestDishes,
                  onSeeMore: actions.onMoreDishesPressed,
                ),
                child: JoudHomeDishes(items: data.bestDishes),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
              JoudHomeSection(
                header: JoudHomeSectionHeader(
                  title: JoudStrings.joudDiscounts,
                  onSeeMore: actions.onMoreDiscountsPressed,
                ),
                child: JoudHomeDishes(items: data.discountDishes),
              ),
              const SizedBox(height: JoudHomeDimensions.sectionSpacing),
            ],
          ),
        ),
      ),
    );
  }
}
