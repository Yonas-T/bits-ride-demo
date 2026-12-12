import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/account/presentation/account_screen.dart';
import '../features/account/presentation/auth_notifier.dart';
import '../features/account/presentation/login_screen.dart';
import '../features/ride_request/presentation/home_screen.dart';
import '../features/trips/presentation/trip_detail_screen.dart';
import '../features/trips/presentation/trip_history_screen.dart';
import 'app_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // The router re-checks `redirect` whenever this notifier changes.
  final signedIn = ValueNotifier<bool>(ref.read(authProvider));
  ref.listen<bool>(authProvider, (_, next) => signedIn.value = next);
  ref.onDispose(signedIn.dispose);

  return GoRouter(
    initialLocation: '/home',
    refreshListenable: signedIn,
    redirect: (context, state) {
      final atLogin = state.matchedLocation == '/login';
      if (!signedIn.value && !atLogin) {
        // Remember where the user wanted to go (for example a deep link).
        return '/login?from=${Uri.encodeComponent(state.uri.toString())}';
      }
      if (signedIn.value && atLogin) {
        return state.uri.queryParameters['from'] ?? '/home';
      }
      return null; // continue
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/trips',
              builder: (context, state) => const TripHistoryScreen(),
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (context, state) =>
                      TripDetailScreen(id: state.pathParameters['id']!),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/account',
              builder: (context, state) => const AccountScreen(),
            ),
          ]),
        ],
      ),
    ],
  );
});
