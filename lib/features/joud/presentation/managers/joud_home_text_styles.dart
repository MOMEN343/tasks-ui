import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';

abstract final class JoudHomeTextStyles {
  // Header
  static const TextStyle welcome = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static const TextStyle userName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const TextStyle points = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );

  // Search
  static const TextStyle search = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  // Quick Actions
  static const TextStyle actionTitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static const TextStyle actionDescription = TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitle,
  );

  static const TextStyle actionLink = TextStyle(
    fontSize: 8,
    fontWeight: FontWeight.w600,
    color: AppColors.joudPrimary,
  );

  // Order Tracking
  static const TextStyle orderTitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.joudPrimary,
  );

  static const TextStyle orderNumber = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );

  static const TextStyle orderDate = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitle,
  );

  static const TextStyle orderStepCompleted = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.joudPrimaryMuted,
  );

  static const TextStyle orderStepActive = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.joudPrimary,
  );

  static const TextStyle orderStepInactive = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitle,
  );

  // Sections
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static const TextStyle seeMore = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.joudPrimary,
  );

  // Map Banner
  static const TextStyle bannerTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: AppColors.joudPrimary,
  );

  static const TextStyle bannerDescription = TextStyle(
    fontSize: 11,
    color: AppColors.black,
  );

  static const TextStyle button = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
  );

  // Cards
  static const TextStyle kitchenName = TextStyle(
    fontSize: 13,
    color: AppColors.black,
  );

  static const TextStyle itemName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.joudPrimary,
  );

  static const TextStyle cardBody = TextStyle(
    fontSize: 10,
    color: AppColors.black,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 8,
    color: AppColors.subtitle,
  );

  static const TextStyle oldPrice = TextStyle(
    fontSize: 9,
    color: AppColors.subtitle,
    decoration: TextDecoration.lineThrough,
  );

  static const TextStyle discountBadge = TextStyle(
    fontSize: 9,
    color: AppColors.white,
  );
}
