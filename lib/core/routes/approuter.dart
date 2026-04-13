part of '../core.dart';
class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => QiblaDashboard(),
      ),
      GoRoute(
        path: '/map',
        name: 'map',
        builder: (context, state) => CustomQiblaMap(),
      ),
      GoRoute(
        path: '/compass',
        name: 'compass',
        builder: (context, state) => const QiblaCompassScreen(),
      ),
    ],
  );
}