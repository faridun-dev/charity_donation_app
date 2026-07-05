import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/core/config/auth_change_notifier.dart';
import 'package:sadaqa_app/features/auth/presentation/views/login_screen.dart';
import 'package:sadaqa_app/features/auth/presentation/views/register_screen.dart';
import 'package:sadaqa_app/features/home/presentation/views/home_screen.dart';
import 'package:sadaqa_app/features/profile/presentation/views/profile_screen.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/views/subscriptions_screen.dart';
import 'package:sadaqa_app/features/wallet/presentation/views/wallet_screen.dart';
import 'package:sadaqa_app/features/wallet/presentation/views/wallet_transactions_screen.dart';
import 'package:sadaqa_app/shared/widgets/app_shell.dart';

const _publicRoutes = {"/login", "/signup"};

final routerConfigProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    refreshListenable: ref.watch(authChangeNotifierProvider),
    redirect: (context, state) async {
      final appPrefs = await ref.read(appPrefsProvider.future);
      final isAuthenticated = appPrefs.hasToken();
      final isOnPublicRoute = _publicRoutes.contains(state.uri.toString());

      if (!isAuthenticated && !isOnPublicRoute) return "/login";
      if (isAuthenticated && isOnPublicRoute) return "/home";
      return null;
    },
    debugLogDiagnostics: true,
    initialLocation: "/home",
    routes: [
      GoRoute(
        name: "login",
        path: "/login",
        builder: (context, state) => LoginScreen(key: state.pageKey),
      ),
      GoRoute(
        name: "signup",
        path: "/signup",
        builder: (context, state) => RegisterScreen(key: state.pageKey),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(name: "home", path: "/home", builder: (context, state) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: "subscriptions",
                path: "/subscriptions",
                builder: (context, state) => const SubscriptionsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: "wallet",
                path: "/wallet",
                builder: (context, state) => const WalletScreen(),
                routes: [
                  GoRoute(
                    name: "wallet-transactions",
                    path: "transactions",
                    builder: (context, state) => const WalletTransactionsScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(name: "profile", path: "/profile", builder: (context, state) => const ProfileScreen())],
          ),
        ],
      ),
    ],
  );
});
