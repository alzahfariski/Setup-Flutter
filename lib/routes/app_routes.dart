import 'package:go_router/go_router.dart';

import '../features/auth/presentation/pages/splash_page.dart';

class AppRoutes {
  static const String root = '/';

  static final GoRouter router = GoRouter(
    initialLocation: root,
    routes: [
      GoRoute(path: root, builder: (context, state) => const SplashPage()),
    ],
  );
}
