import 'package:go_router/go_router.dart';

import '../../features/articles/models/article.dart' show Article;
import '../../features/articles/presentation/screens/article_detail_screen.dart'
    show ArticleDetailScreen;
import '../../features/articles/presentation/screens/articles_screen.dart'
    show ArticlesScreen;
import '../../features/articles/presentation/screens/create_article_screen.dart'
    show CreateArticleScreen;
import '../../features/auth/presentation/screens/login_screen.dart'
    show LoginScreen;
import '../../features/profile/presentation/screens/profile_screen.dart'
    show ProfileScreen;
import '../../features/shell/presentation/app_shell.dart' show AppShell;
import '../../features/utils/presentation/screens/image_viewer_screen.dart'
    show ImageViewerArgs, ImageViewerScreen;
import '../../features/utils/presentation/screens/splash_screen.dart'
    show SplashScreen;
import '../helpers/app_helpers.dart' show AppHelpers, AppTransition;

class AppRouter {
  static final GoRouter _routerConfig = GoRouter(
    initialLocation: SplashScreen.routeName,
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      AppHelpers.createCustomTransitionRouteExtra(
        path: SplashScreen.routeName,
        transition: AppTransition.none,
        screenBuilder: (extra, params) => const SplashScreen(),
      ),
      AppHelpers.createCustomTransitionRouteExtra(
        path: LoginScreen.routeName,
        transition: AppTransition.fade,
        screenBuilder: (extra, params) => const LoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, shell) => AppHelpers.fadePage(
          key: state.pageKey,
          child: AppShell(shell: shell),
        ),
        branches: [
          for (final (path, screen) in const [
            (ArticlesScreen.routeName, ArticlesScreen()),
            (ProfileScreen.routeName, ProfileScreen()),
          ])
            StatefulShellBranch(
              routes: [
                AppHelpers.createCustomTransitionRouteExtra(
                  path: path,
                  transition: AppTransition.none,
                  screenBuilder: (extra, params) => screen,
                ),
              ],
            ),
        ],
      ),
      AppHelpers.createCustomTransitionRouteExtra<Article>(
        path: ArticleDetailScreen.routeName,
        screenBuilder: (extra, params) => ArticleDetailScreen(initial: extra!),
      ),
      AppHelpers.createCustomTransitionRouteExtra(
        path: CreateArticleScreen.routeName,
        transition: AppTransition.fadeSlide,
        screenBuilder: (extra, params) => const CreateArticleScreen(),
      ),
      AppHelpers.createCustomTransitionRouteExtra<ImageViewerArgs>(
        path: ImageViewerScreen.routeName,
        transition: AppTransition.overlay,
        screenBuilder: (extra, params) => ImageViewerScreen(args: extra!),
      ),
    ],
  );

  static GoRouter get router => _routerConfig;
}
