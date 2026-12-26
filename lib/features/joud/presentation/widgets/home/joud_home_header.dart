import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';
import 'package:tasks_ui/features/joud/presentation/widgets/home/joud_home_search_bar.dart';

class JoudHomeHeader extends StatelessWidget {
  const JoudHomeHeader({
    super.key,
    required this.userName,
    required this.pointsText,
    this.profileImage,
    this.onLocationPressed,
    this.onNotificationsPressed,
    this.onPointsPressed,
    this.onSearchChanged,
    this.onSearchPressed,
    this.onFilterPressed,
  });

  final String userName;
  final String pointsText;
  final ImageProvider? profileImage;
  final VoidCallback? onLocationPressed;
  final VoidCallback? onNotificationsPressed;
  final VoidCallback? onPointsPressed;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onFilterPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.joudPrimary,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            JoudHomeDimensions.horizontalPadding,
            JoudHomeDimensions.headerTopPadding,
            JoudHomeDimensions.horizontalPadding,
            JoudHomeDimensions.headerBottomPadding,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: JoudHomeDimensions.avatarRadius,
                    backgroundColor: AppColors.white,
                    backgroundImage: profileImage,
                    child: profileImage == null
                        ? const Icon(
                            JoudHomeIcons.person,
                            color: AppColors.joudPrimary,
                          )
                        : null,
                  ),
                  const SizedBox(width: JoudHomeDimensions.headerItemsSpacing),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          JoudStrings.homeWelcome,
                          style: JoudHomeTextStyles.welcome,
                        ),
                        Text(userName, style: JoudHomeTextStyles.userName),
                        const SizedBox(
                          height: JoudHomeDimensions.headerBadgeTopSpacing,
                        ),
                        _PointsBadge(text: pointsText, onTap: onPointsPressed),
                      ],
                    ),
                  ),
                  _HeaderCircleButton(
                    icon: JoudHomeIcons.location,
                    onPressed: onLocationPressed,
                  ),
                  const SizedBox(width: JoudHomeDimensions.headerActionSpacing),
                  _HeaderCircleButton(
                    icon: JoudHomeIcons.notifications,
                    onPressed: onNotificationsPressed,
                  ),
                ],
              ),
              const SizedBox(height: JoudHomeDimensions.headerSearchSpacing),
              JoudHomeSearchBar(
                onChanged: onSearchChanged,
                onSearch: onSearchPressed,
                onFilter: onFilterPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PointsBadge extends StatelessWidget {
  const _PointsBadge({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: JoudHomeDimensions.headerBadgeHorizontalPadding,
          vertical: JoudHomeDimensions.headerBadgeVerticalPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.joudHeaderBadgeBackground,
          borderRadius: BorderRadius.circular(
            JoudHomeDimensions.headerBadgeRadius,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              JoudHomeIcons.points,
              color: AppColors.white,
              size: JoudHomeDimensions.headerBadgeIconSize,
            ),
            const SizedBox(width: JoudHomeDimensions.headerBadgeSpacing),
            Text(text, style: JoudHomeTextStyles.points),
            const SizedBox(width: JoudHomeDimensions.headerBadgeSpacing),
            const Icon(
              JoudHomeIcons.chevron,
              color: AppColors.white,
              size: JoudHomeDimensions.headerBadgeIconSize,
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderCircleButton extends StatelessWidget {
  const _HeaderCircleButton({required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: JoudHomeDimensions.headerActionButtonSize,
          height: JoudHomeDimensions.headerActionButtonSize,
          child: Icon(
            icon,
            color: AppColors.joudPrimary,
            size: JoudHomeDimensions.headerIconSize,
          ),
        ),
      ),
    );
  }
}
