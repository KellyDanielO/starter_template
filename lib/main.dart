import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:toastification/toastification.dart';

import 'core/constants/app_constants.dart' show AppConstants;
import 'core/constants/app_router.dart' show AppRouter;
import 'core/design/app_scroll_behavior.dart' show AppScrollBehavior;
import 'core/design/app_theme.dart' show AppTheme;
import 'features/auth/presentation/widgets/session_listener.dart'
    show SessionListener;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(AppTheme.overlayStyle);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: SessionListener(
        child: MaterialApp.router(
          title: AppConstants.appName,
          theme: AppTheme.light,
          themeMode: ThemeMode.light,
          scrollBehavior: const AppScrollBehavior(),
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
