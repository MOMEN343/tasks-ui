import 'package:flutter/material.dart';
import 'package:tasks_ui/core/managers/app_colors.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_icons.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_strings.dart';

class JoudHomeSectionHeader extends StatelessWidget {
  const JoudHomeSectionHeader({super.key, required this.title, this.onSeeMore});

  final String title;
  final VoidCallback? onSeeMore;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: JoudHomeTextStyles.sectionTitle)),
        GestureDetector(
          onTap: onSeeMore,
          child: const Row(
            children: [
              Text(JoudStrings.seeMore, style: JoudHomeTextStyles.seeMore),
              Icon(
                JoudHomeIcons.chevron,
                color: AppColors.joudPrimary,
                size: JoudHomeDimensions.smallIconSize,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
