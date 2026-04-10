import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_assets.dart' show AppAssets;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../auth/presentation/screens/login_screen.dart' show LoginScreen;

class SplashScreen extends HookConsumerWidget {
  static const routeName = '/splash';
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        AppHelpers.goNamedReplacement(
          routeName: LoginScreen.routeName,
          context: context,
        );
      });
      return null;
    }, const []);
    return Scaffold(
      body: Center(child: Image.asset(AppAssets.logo, width: 200, height: 200)),
    );
  }
}
