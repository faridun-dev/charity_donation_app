import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/features/auth/presentation/screens/login_screen.dart';
import 'package:sadaqa_app/features/home/presentation/screens/home_screen.dart';

final routerConfigProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    redirect: (context, state) async {
      final appPrefs = await ref.read(appPrefsProvider.future);

      final isAuthenticated = appPrefs.hasToken();

      if (!isAuthenticated && state.uri.toString() != "/login") {
        return "/login";
      }

      return null;
    },
    debugLogDiagnostics: true,
    initialLocation: "/home",
    routes: [
      GoRoute(
        name: "home",
        path: "/",
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        name: "login",
        path: "/login",
        builder: (context, state) => LoginScreen(key: state.pageKey),
      ),
    ],
  );
});
