import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data_state/no_retry.dart' show noRetry;
import '../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../service/auth_service.dart' show AuthService;
import '../models/user.dart' show User;

part 'auth_provider.g.dart';

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) => AuthService();

@Riverpod(keepAlive: true, retry: noRetry)
class CurrentUser extends _$CurrentUser {
  @override
  Future<User?> build() {
    AppHelpers.onSessionExpired = () {
      if (state.value != null) state = const AsyncData(null);
    };
    ref.onDispose(() => AppHelpers.onSessionExpired = null);
    return ref.watch(authServiceProvider).restoreSession();
  }

  Future<User> login({required String email, required String password}) async {
    final user = await ref
        .read(authServiceProvider)
        .login(email: email, password: password);
    state = AsyncData(user);
    return user;
  }

  Future<void> logout() async {
    await ref.read(authServiceProvider).logout();
    state = const AsyncData(null);
  }
}

@Riverpod(keepAlive: true)
String? currentUserId(Ref ref) => ref.watch(currentUserProvider).value?.id;
