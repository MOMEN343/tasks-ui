import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudHomeSearchBar extends StatelessWidget {
  const JoudHomeSearchBar({
    super.key,
    this.onChanged,
    this.onSearch,
    this.onFilter,
  });

  final ValueChanged<String>? onChanged;
  final VoidCallback? onSearch;
  final VoidCallback? onFilter;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: JoudHomeDimensions.searchHeight,
      decoration: BoxDecoration(
        color: AppColors.joudSearchBackground,
        borderRadius: BorderRadius.circular(JoudHomeDimensions.searchRadius),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onSearch,
            icon: const Icon(
              JoudHomeIcons.search,
              color: AppColors.white,
              size: JoudHomeDimensions.searchIconSize,
            ),
          ),
          Expanded(
            child: TextField(
              textAlign: TextAlign.start,
              style: JoudHomeTextStyles.search,
              onChanged: onChanged,
              decoration: const InputDecoration(
                isDense: true,
                hintText: JoudStrings.searchHint,
                hintStyle: JoudHomeTextStyles.search,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: JoudHomeDimensions.searchHorizontalPadding,
                ),
              ),
            ),
          ),
          Container(
            width: JoudHomeDimensions.searchDividerWidth,
            height: JoudHomeDimensions.searchDividerHeight,
            color: AppColors.joudSearchDivider,
          ),
          IconButton(
            onPressed: onFilter,
            icon: const Icon(
              JoudHomeIcons.filters,
              color: AppColors.white,
              size: JoudHomeDimensions.searchIconSize,
            ),
          ),
        ],
      ),
    );
  }
}
