import 'package:flutter/material.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_text_styles.dart';
import 'package:tasks_ui/features/joud/presentation/models/joud_kitchen_item.dart';

class JoudHomeKitchens extends StatelessWidget {
  const JoudHomeKitchens({super.key, required this.items});

  final List<JoudKitchenItem> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final item in items)
          Expanded(
            child: GestureDetector(
              onTap: item.onPressed,
              child: Column(
                children: [
                  Image.asset(
                    item.imagePath,
                    height: JoudHomeDimensions.kitchenImageSize,
                  ),
                  const SizedBox(height: JoudHomeDimensions.mediumSpacing),
                  Text(item.name, style: JoudHomeTextStyles.kitchenName),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
