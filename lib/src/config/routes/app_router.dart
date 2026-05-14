import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prompt_pocket/src/presentation/screens/home_screen.dart';
import 'package:prompt_pocket/src/presentation/screens/splash_screen.dart';
import 'package:prompt_pocket/src/presentation/screens/release_manager_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: '/home',
        builder: (BuildContext context, GoRouterState state) {
          return const HomeScreen();
        },
      ),
      GoRoute(
        path: '/release',
        builder: (BuildContext context, GoRouterState state) {
          return const ReleaseManagerScreen();
        },
      ),
    ],
  );
}
