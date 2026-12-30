import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_sahulat/core/router/route_names.dart';
import 'package:sehat_sahulat/features/auth/presentation/screens/login_screen.dart';
import 'package:sehat_sahulat/features/auth/presentation/screens/otp_screen.dart';
import 'package:sehat_sahulat/features/guidance/presentation/screens/directory_screen.dart';
import 'package:sehat_sahulat/features/guidance/presentation/screens/emergency_screen.dart';
import 'package:sehat_sahulat/features/guidance/presentation/screens/home_screen.dart';
import 'package:sehat_sahulat/features/guidance/presentation/screens/result_screen.dart';
import 'package:sehat_sahulat/features/guidance/presentation/screens/slip_screen.dart';
import 'package:sehat_sahulat/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sehat_sahulat/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:sehat_sahulat/features/shell/presentation/screens/app_shell.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.otp,
      builder: (context, state) => const OtpScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: RouteNames.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: RouteNames.emergency,
          builder: (context, state) => const EmergencyScreen(),
        ),
        GoRoute(
          path: RouteNames.result,
          builder: (context, state) => const ResultScreen(),
        ),
        GoRoute(
          path: RouteNames.slip,
          builder: (context, state) => const SlipScreen(),
        ),
        GoRoute(
          path: RouteNames.directory,
          builder: (context, state) => const DirectoryScreen(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri.path}'))),
);
