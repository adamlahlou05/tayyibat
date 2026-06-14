import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/about/about_screen.dart';
import '../features/categories/categories_screen.dart';
import '../features/disclaimer/disclaimer_screen.dart';
import '../features/favorites/favorites_screen.dart';
import '../features/food_detail/food_detail_screen.dart';
import '../features/food_list/food_list_screen.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/language_screen.dart';
import '../features/search/search_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shell/main_shell.dart';
import '../providers/app_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      final chosen = ref.read(localeControllerProvider) != null;
      final atLanguage = state.matchedLocation == '/language';
      if (!chosen && !atLanguage) return '/language';
      if (chosen && atLanguage) return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguageScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/categories',
                builder: (c, s) => const CategoriesScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/search', builder: (c, s) => const SearchScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/favorites',
                builder: (c, s) => const FavoritesScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
                path: '/settings', builder: (c, s) => const SettingsScreen()),
          ]),
        ],
      ),
      GoRoute(
        path: '/category/:id',
        builder: (c, s) =>
            FoodListScreen(categoryId: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/allowed',
        builder: (c, s) => const FoodListScreen(scope: 'allowed'),
      ),
      GoRoute(
        path: '/forbidden',
        builder: (c, s) => const FoodListScreen(scope: 'forbidden'),
      ),
      GoRoute(
        path: '/food/:id',
        builder: (c, s) => FoodDetailScreen(foodId: s.pathParameters['id']!),
      ),
      GoRoute(path: '/history', builder: (c, s) => const HistoryScreen()),
      GoRoute(path: '/disclaimer', builder: (c, s) => const DisclaimerScreen()),
      GoRoute(path: '/about', builder: (c, s) => const AboutScreen()),
    ],
  );
});
