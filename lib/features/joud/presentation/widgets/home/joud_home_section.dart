import 'package:flutter/material.dart';
import 'package:tasks_ui/features/joud/presentation/managers/joud_home_dimensions.dart';

class JoudHomeSection extends StatelessWidget {
  const JoudHomeSection({super.key, required this.header, required this.child});

  final Widget header;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: JoudHomeDimensions.horizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          const SizedBox(height: JoudHomeDimensions.sectionHeaderSpacing),
          child,
        ],
      ),
    );
  }
}
