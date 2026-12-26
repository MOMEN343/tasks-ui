import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudHomeQuickActions extends StatelessWidget {
  const JoudHomeQuickActions({
    super.key,
    required this.readyDescription,
    required this.customDescription,
    required this.readyActionLabel,
    required this.customActionLabel,
    this.onReadyPressed,
    this.onCustomPressed,
  });

  final String readyDescription;
  final String customDescription;
  final String readyActionLabel;
  final String customActionLabel;
  final VoidCallback? onReadyPressed;
  final VoidCallback? onCustomPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: JoudHomeDimensions.horizontalPadding,
      ),
      child: Row(
        children: [
          Expanded(
            child: _QuickActionCard(
              title: JoudStrings.customOrder,
              description: customDescription,
              actionLabel: customActionLabel,
              iconPath: JoudAssets.orderIcon,
              onPressed: onCustomPressed,
            ),
          ),
          const SizedBox(width: JoudHomeDimensions.quickActionSpacing),
          Expanded(
            child: _QuickActionCard(
              title: JoudStrings.readyDishes,
              description: readyDescription,
              actionLabel: readyActionLabel,
              iconPath: JoudAssets.readyOrderIcon,
              onPressed: onReadyPressed,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.iconPath,
    this.onPressed,
  });

  final String title;
  final String description;
  final String actionLabel;
  final String iconPath;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: JoudHomeDimensions.quickActionHeight,
      padding: const EdgeInsets.symmetric(
        vertical: JoudHomeDimensions.quickActionPaddingVertical,
        horizontal: JoudHomeDimensions.quickActionPaddingHorizontal,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(JoudHomeDimensions.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: JoudHomeDimensions.cardShadowBlur,
            offset: JoudHomeDimensions.cardShadowOffset,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: JoudHomeDimensions.quickActionIconBoxSize,
            height: JoudHomeDimensions.quickActionIconBoxSize,
            decoration: BoxDecoration(
              color: AppColors.joudQuickActionIconBg,
              borderRadius: BorderRadius.circular(
                JoudHomeDimensions.quickActionIconBoxRadius,
              ),
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                width: JoudHomeDimensions.quickActionIconSize,
                height: JoudHomeDimensions.quickActionIconSize,
              ),
            ),
          ),
          const SizedBox(height: JoudHomeDimensions.quickActionContentSpacing),
          Text(
            title,
            style: JoudHomeTextStyles.actionTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: JoudHomeDimensions.quickActionTitleSpacing),
          Text(
            description,
            style: JoudHomeTextStyles.actionDescription,
            textAlign: TextAlign.center,
            maxLines: JoudHomeDimensions.quickActionDescriptionMaxLines,
          ),
          const SizedBox(height: JoudHomeDimensions.quickActionContentSpacing2),
          GestureDetector(
            onTap: onPressed,
            child: Text(
              actionLabel,
              style: JoudHomeTextStyles.actionLink,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
