import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart'
    show LoginScreen;
import '../../features/utils/presentation/screens/splash_screen.dart'
    show SplashScreen;
import '../helpers/app_helpers.dart' show AppHelpers;

class AppRouter {
  static final GoRouter _routerConfig = GoRouter(
    initialLocation: SplashScreen.routeName,
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      AppHelpers.createCustomTransitionRouteExtra(
        path: SplashScreen.routeName,
        screenBuilder: (extra, params) => SplashScreen(),
      ),
      AppHelpers.createCustomTransitionRouteExtra(
        path: LoginScreen.routeName,
        screenBuilder: (extra, params) => LoginScreen(),
      ),
    ],
  );
  static GoRouter get router => _routerConfig;
}
