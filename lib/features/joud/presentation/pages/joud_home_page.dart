import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/features/joud/presentation/providers/joud_home_provider.dart';
import 'package:tasks_ui/features/joud/presentation/screens/joud_home_screen.dart';

class JoudHomePage extends ConsumerWidget {
  const JoudHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return JoudHomeScreen(data: ref.watch(joudHomeControllerProvider));
  }
}
