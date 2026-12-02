import 'dart:async' show Timer;

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_assets.dart' show AppAssets;
import '../../../../core/constants/app_constants.dart' show AppConstants;
import '../../../../core/design/app_motion.dart' show AppMotion;
import '../../../../core/design/extension.dart' show TypoExtension;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/widgets/svg_icon.dart' show SvgIcon;
import '../../../articles/presentation/screens/articles_screen.dart'
    show ArticlesScreen;
import '../../../auth/presentation/screens/login_screen.dart' show LoginScreen;

class SplashScreen extends HookConsumerWidget {
  static const routeName = '/splash';

  const SplashScreen({super.key});

  static Future<String> _destination() async {
    final loggedIn = await AppHelpers().isLoggedIn();
    return loggedIn ? ArticlesScreen.routeName : LoginScreen.routeName;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useAnimationController(duration: AppMotion.slow);
    final reveal = useMemoized(
      () => CurvedAnimation(parent: controller, curve: AppMotion.emphasized),
    );

    useEffect(() {
      final start = Timer(
        const Duration(milliseconds: 200),
        controller.forward,
      );
      final destination = _destination();
      final leave = Timer(const Duration(milliseconds: 1400), () async {
        final route = await destination;
        if (!context.mounted) return;
        AppHelpers.goNamedReplacement(routeName: route, context: context);
      });
      return () {
        start.cancel();
        leave.cancel();
      };
    }, const []);

    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: reveal,
          child: ScaleTransition(
            scale: Tween(begin: 0.92, end: 1.0).animate(reveal),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                const SvgIcon(icon: AppAssets.logo, width: 72, height: 72),
                Text(AppConstants.appName, style: context.title2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
