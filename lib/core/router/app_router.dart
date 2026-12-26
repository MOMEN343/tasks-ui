import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tasks_ui/features/joud/presentation/pages/joud_home_page.dart';
import 'package:tasks_ui/features/joud/presentation/pages/joud_onboarding_page.dart';
import 'package:tasks_ui/features/joud/presentation/providers/joud_splash_provider.dart';
import 'package:tasks_ui/features/joud/presentation/screens/joud_splash_screen.dart';
import 'package:tasks_ui/features/khayati/presentation/pages/onboarding_page.dart';
import 'package:tasks_ui/features/khayati/presentation/providers/splash_provider.dart';
import 'package:tasks_ui/features/khayati/presentation/screens/splash_screen.dart';

abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String joudSplash = '/joud';
  static const String joudOnboarding = '/joud/onboarding';
  static const String joudHome = '/joud/home';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.joudHome,
    redirect: (context, state) {
      final location = state.matchedLocation;
      
      // Temporary: Skip onboarding flow while developing Joud Home.
      if (location == AppRoutes.joudHome) {
        return null;
      }

      if (location.startsWith(AppRoutes.joudSplash)) {
        final joudSplashCompleted = ref.read(joudSplashProvider);
        final isJoudSplashRoute = location == AppRoutes.joudSplash;

        if (!joudSplashCompleted && !isJoudSplashRoute) {
          return AppRoutes.joudSplash;
        }

        if (joudSplashCompleted && isJoudSplashRoute) {
          return AppRoutes.joudOnboarding;
        }

        return null;
      }

      final splashCompleted = ref.read(splashProvider);
      final isSplashRoute = location == AppRoutes.splash;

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
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.joudSplash,
        builder: (context, state) => const JoudSplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.joudOnboarding,
        builder: (context, state) => const JoudOnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.joudHome,
        builder: (context, state) => const JoudHomePage(),
      ),
    ],
  );

  ref.listen(splashProvider, (previous, next) {
    router.refresh();
  });

  ref.listen(joudSplashProvider, (previous, next) {
    router.refresh();
  });

  ref.onDispose(router.dispose);

  return router;
});
