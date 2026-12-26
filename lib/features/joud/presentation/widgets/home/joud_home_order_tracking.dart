import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_assets.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudHomeOrderTracking extends StatelessWidget {
  const JoudHomeOrderTracking({
    super.key,
    required this.orderNumber,
    required this.orderDateTime,
  });

  final String orderNumber;
  final String orderDateTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: JoudHomeDimensions.horizontalPadding,
      ),
      padding: const EdgeInsets.all(JoudHomeDimensions.orderCardPadding),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      JoudStrings.orderNumber,
                      style: JoudHomeTextStyles.orderTitle,
                    ),
                    const SizedBox(
                      height: JoudHomeDimensions.orderTitleNumberSpacing,
                    ),
                    Text(orderNumber, style: JoudHomeTextStyles.orderNumber),
                    const SizedBox(
                      height: JoudHomeDimensions.orderNumberDateSpacing,
                    ),
                    Text(orderDateTime, style: JoudHomeTextStyles.orderDate),
                  ],
                ),
              ),
              SvgPicture.asset(
                JoudAssets.orderInfoIcon,
                width: JoudHomeDimensions.orderImageWidth,
                height: JoudHomeDimensions.orderImageHeight,
                fit: BoxFit.contain,
              ),
            ],
          ),
          const SizedBox(height: JoudHomeDimensions.orderDividerTopSpacing),
          const Divider(
            height: JoudHomeDimensions.orderDividerThickness,
            thickness: JoudHomeDimensions.orderDividerThickness,
            color: AppColors.joudOrderDivider,
          ),
          const SizedBox(height: JoudHomeDimensions.orderDividerBottomSpacing),
          const Row(
            children: [
              _OrderStepGradientCircle(
                icon: JoudHomeIcons.orderChoose,
                circleSize: JoudHomeDimensions.orderStepCircleSize,
                iconSize: JoudHomeDimensions.orderStepIconSize,
                isActive: false,
              ),
              Expanded(
                child: _OrderStepConnector(
                  gradient: LinearGradient(
                    colors: [AppColors.joudPrimary, AppColors.joudPrimary],
                  ),
                ),
              ),
              _OrderStepGradientCircle(
                icon: JoudHomeIcons.orderDelivery,
                circleSize: JoudHomeDimensions.orderStepActiveCircleSize,
                iconSize: JoudHomeDimensions.orderStepActiveIconSize,
                isActive: true,
              ),
              Expanded(
                child: _OrderStepConnector(
                  gradient: LinearGradient(
                    begin: AlignmentDirectional.centerStart,
                    end: AlignmentDirectional.centerEnd,
                    colors: [
                      AppColors.joudPrimary,
                      AppColors.joudPrimaryTransparent,
                    ],
                  ),
                ),
              ),
              _OrderStepInactiveCircle(icon: JoudHomeIcons.orderDone),
            ],
          ),
          const SizedBox(height: JoudHomeDimensions.orderStepLabelSpacing),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: JoudHomeDimensions.orderStepRowInset,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _OrderStepLabel(
                  label: JoudStrings.chooseMeal,
                  textStyle: JoudHomeTextStyles.orderStepCompleted,
                ),
                _OrderStepLabel(
                  label: JoudStrings.deliverOrder,
                  textStyle: JoudHomeTextStyles.orderStepActive,
                ),
                _OrderStepLabel(
                  label: JoudStrings.completeOrder,
                  textStyle: JoudHomeTextStyles.orderStepInactive,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderStepGradientCircle extends StatelessWidget {
  const _OrderStepGradientCircle({
    required this.icon,
    required this.circleSize,
    required this.iconSize,
    required this.isActive,
  });

  final IconData icon;
  final double circleSize;
  final double iconSize;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: circleSize,
      height: JoudHomeDimensions.orderStepCircleAreaHeight,
      child: Center(
        child: Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.joudPrimary, AppColors.joudPrimaryLight],
              stops: JoudHomeDimensions.orderStepFadeStops,
            ),
            boxShadow: isActive
                ? const [
                    BoxShadow(
                      color: AppColors.joudOrderStepActiveShadow,
                      blurRadius: JoudHomeDimensions.orderStepActiveShadowBlur,
                      spreadRadius:
                          JoudHomeDimensions.orderStepActiveShadowSpread,
                    ),
                  ]
                : null,
          ),
          child: Icon(icon, color: AppColors.white, size: iconSize),
        ),
      ),
    );
  }
}

class _OrderStepInactiveCircle extends StatelessWidget {
  const _OrderStepInactiveCircle({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: JoudHomeDimensions.orderStepCircleSize,
      height: JoudHomeDimensions.orderStepCircleAreaHeight,
      child: Center(
        child: Container(
          width: JoudHomeDimensions.orderStepCircleSize,
          height: JoudHomeDimensions.orderStepCircleSize,
          decoration: const BoxDecoration(
            color: AppColors.joudOrderStepInactiveBg,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: AppColors.subtitle,
            size: JoudHomeDimensions.orderStepIconSize,
          ),
        ),
      ),
    );
  }
}

class _OrderStepConnector extends StatelessWidget {
  const _OrderStepConnector({required this.gradient});

  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: JoudHomeDimensions.orderStepConnectorHeight,
      decoration: BoxDecoration(gradient: gradient),
    );
  }
}

class _OrderStepLabel extends StatelessWidget {
  const _OrderStepLabel({required this.label, required this.textStyle});

  final String label;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: JoudHomeDimensions.orderStepWidth,
      child: Text(label, textAlign: TextAlign.center, style: textStyle),
    );
  }
}
