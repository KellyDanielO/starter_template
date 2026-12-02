import 'package:flutter/widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_router.dart' show AppRouter;
import '../../providers/auth_provider.dart' show currentUserProvider;
import '../screens/login_screen.dart' show LoginScreen;

/// Sends the user to login whenever the session ends, whether they logged out
/// or the server rejected the refresh token.
class SessionListener extends ConsumerWidget {
  final Widget child;

  const SessionListener({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(currentUserProvider, (previous, next) {
      if (previous?.value != null && next.value == null) {
        AppRouter.router.go(LoginScreen.routeName);
      }
    });
    return child;
  }
}
