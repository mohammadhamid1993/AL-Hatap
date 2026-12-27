import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

abstract final class Routes {
  static const home = '/';
}

GoRouter createRouter() => GoRouter(
  routes: [
    GoRoute(
      path: Routes.home,
      builder: (_, _) => const FoundationScreen(appName: 'تطبيق الزبائن'),
    ),
  ],
  errorBuilder: (_, _) => const NotFoundScreen(),
);
