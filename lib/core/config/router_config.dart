import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/config/app_prefs.dart';
import 'package:sadaqa_app/views/home_view.dart';
import 'package:sadaqa_app/views/login_view.dart';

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
      GoRoute(path: "/login", builder: (context, state) => LoginView()),
      GoRoute(path: "/home", builder: (context, state) => HomeView()),
    ],
  );
});
