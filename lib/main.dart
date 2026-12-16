import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasks_ui/core/managers/app_strings.dart';
import 'package:tasks_ui/core/router/app_router.dart';
import 'package:tasks_ui/core/services/app_assets_preloader.dart';
import 'package:tasks_ui/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppAssetsPreloader.load();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: AppStrings.projectTitle,
      theme: AppTheme.khayati,
      routerConfig: router,
    );
  }
}
