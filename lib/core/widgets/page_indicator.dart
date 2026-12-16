import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/core/managers/app_dimensions.dart';
import 'package:tasks_ui/core/managers/app_durations.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  final int currentPage;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: List.generate(pageCount, (index) {
          final isActive = index == currentPage;

          return Expanded(
            child: AnimatedContainer(
              duration: AppDurations.pageIndicatorAnimation,
              height: AppDimensions.pageIndicatorHeight,
              margin: EdgeInsets.symmetric(
                horizontal: AppDimensions.pageIndicatorHorizontalMargin,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? Theme.of(context).colorScheme.primary
                    : AppColors.pageIndicatorInactive,
                borderRadius: BorderRadius.circular(
                  AppDimensions.pageIndicatorBorderRadius,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
