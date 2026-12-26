import 'package:flutter/material.dart';

abstract final class JoudHomeDimensions {
  // General
  static const double horizontalPadding = 16;
  static const double sectionSpacing = 24;
  static const double cardRadius = 12;

  // Header
  static const double headerTopPadding = 12;
  static const double headerBottomPadding = 30;
  static const double avatarRadius = 26;
  static const double headerIconSize = 20;
  static const double headerActionButtonSize = 36;
  static const double headerActionSpacing = 8;
  static const double headerItemsSpacing = 10;
  static const double headerBadgeTopSpacing = 4;
  static const double headerBadgeRadius = 12;
  static const double headerBadgeHorizontalPadding = 8;
  static const double headerBadgeVerticalPadding = 3;
  static const double headerBadgeSpacing = 4;
  static const double headerBadgeIconSize = 12;
  static const double headerSearchSpacing = 14;

  // Search
  static const double searchHeight = 44;
  static const double searchRadius = 10;
  static const double searchHorizontalPadding = 12;
  static const double searchIconSize = 20;
  static const double searchDividerWidth = 1;
  static const double searchDividerHeight = 24;

  // Quick Actions
  static const double quickActionsTopSpacing = 16;
  static const double quickActionSpacing = 14;
  static const double quickActionHeight = 138;
  static const double quickActionPaddingVertical = 12;
  static const double quickActionPaddingHorizontal = 30;
  static const double quickActionIconBoxSize = 48;
  static const double quickActionIconBoxRadius = 10;
  static const double quickActionIconSize = 26;
  static const double quickActionContentSpacing = 2;
  static const double quickActionContentSpacing2 = 8;
  static const double quickActionTitleSpacing = 4;
  static const int quickActionDescriptionMaxLines = 2;
  static const double quickActionsFloatingOffset = 20;

  // Cards Shadow
  static const double cardShadowBlur = 8;
  static const Offset cardShadowOffset = Offset(0, 2);

  // Order Tracking
  static const double orderCardPadding = 16;
  static const double orderImageWidth = 78;
  static const double orderImageHeight = 68;
  static const double orderTitleNumberSpacing = 4;
  static const double orderNumberDateSpacing = 6;
  static const double orderDividerTopSpacing = 12;
  static const double orderDividerBottomSpacing = 18;
  static const double orderDividerThickness = 1;
  static const double orderStepWidth = 74;
  static const double orderStepCircleAreaHeight = 56;
  static const double orderStepCircleSize = 48;
  static const double orderStepActiveCircleSize = 54;
  static const double orderStepIconSize = 22;
  static const double orderStepActiveIconSize = 26;
  static const double orderStepActiveShadowBlur = 12;
  static const double orderStepActiveShadowSpread = 1;
  static const double orderStepConnectorHeight = 4;
  static const double orderStepLabelSpacing = 10;
  static const double orderStepRowInset = 13;
  static const List<double> orderStepFadeStops = [0.3, 0.85];
  
  // Section Header
  static const double sectionHeaderSpacing = 12;
  static const double cardSpacing = 12;
  static const double smallSpacing = 4;
  static const double mediumSpacing = 8;
  static const double smallIconSize = 12;

  // Map Banner
  static const double bannerPadding = 12;
  static const double bannerImageWidth = 104;
  static const double bannerImageHeight = 99;
  static const double buttonRadius = 6;
  static const double buttonHeight = 33;

  // Kitchens
  static const double kitchenImageSize = 76;

  // Chefs
  static const double chefImageHeight = 130;
  static const double chefCardTopOffset = 72;
  static const double chefCardTopPadding = 64;
  static const double chefCardPadding = 8;
  static const double chefDishImageSize = 46;
  static const double chefAccentWidth = 2;
  static const double chefWaveTop = 90;
  static const double chefWhiteWaveTop = 100;
  static const double chefWaveHeight = 36;

  // Dishes
  static const double dishImageSize = 126;
  static const double dishCardTopOffset = 56;
  static const double dishCardTopPadding = 76;
  static const double dishCardPadding = 8;
  static const double discountBadgePadding = 6;
  static const double discountBadgeTop = 92;
  static const int dishDescriptionMaxLines = 2;
    static const double currencyIconSize = 10;
}
