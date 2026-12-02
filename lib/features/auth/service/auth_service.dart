import '../../../core/constants/app_constants.dart' show AppConstants;
import '../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../models/user.dart' show User;
import '../models/auth_api.dart';
import 'mock/auth_mock_data.dart' show AuthMockData;
import 'remote/rest_client.dart' show RestClient;

class AuthService {
  final RestClient client;

  AuthService({RestClient? client})
    : client = client ?? RestClient(AppHelpers().dioConfig());

  Future<String> _token() => AppHelpers().bearerToken();

  Future<User> login({required String email, required String password}) =>
      AppHelpers.handleApiRequest(() async {
        if (AppConstants.useMockData) {
          await AuthMockData.latency();
          final user = AuthMockData.login(email);
          await AppHelpers().saveTokens(
            AuthMockData.accessToken,
            AuthMockData.refreshToken,
          );
          return user;
        }
        final response = await client.login(
          LoginRequest(email: email.trim(), password: password),
        );
        await AppHelpers().saveTokens(
          response.data.accessToken,
          response.data.refreshToken,
        );
        return response.data.user.toUser();
      });

  /// The signed-in user, or null when there is no stored session.
  Future<User?> restoreSession() async {
    if (!await AppHelpers().isLoggedIn()) return null;
    return AppHelpers.handleApiRequest(() async {
      if (AppConstants.useMockData) return AuthMockData.user();
      final response = await client.getMe(token: await _token());
      return response.data.toUser();
    });
  }

  /// Signs out locally even when the server can't be reached.
  Future<void> logout() async {
    try {
      if (!AppConstants.useMockData) {
        await AppHelpers.handleApiRequest(
          () async => client.logout(token: await _token()),
        );
      }
    } finally {
      await AppHelpers().clearTokens();
    }
  }
}
