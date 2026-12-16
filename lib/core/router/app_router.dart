
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tasks_ui/features/khayati/presentation/providers/splash_provider.dart';
import 'package:tasks_ui/features/khayati/presentation/screens/onboarding_screen.dart';
import 'package:tasks_ui/features/khayati/presentation/screens/splash_screen.dart';

abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final splashCompleted = ref.read(splashProvider);
      final isSplashRoute = state.matchedLocation == AppRoutes.splash;

      if (!splashCompleted && !isSplashRoute) {
        return AppRoutes.splash;
      }

      if (splashCompleted && isSplashRoute) {
        return AppRoutes.onboarding;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
    ],
  );

  ref.listen(splashProvider, (previous, next) {
    router.refresh();
  });

  ref.onDispose(router.dispose);

  return router;
});
