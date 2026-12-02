import '../../../../core/constants/demo_data.dart' show DemoData;
import '../../../../core/data_state/data_state.dart' show DataFailure;
import '../../models/user.dart' show User;

class AuthMockData {
  const AuthMockData._();

  static const accessToken = 'mock-access-token';
  static const refreshToken = 'mock-refresh-token';

  static Future<void> latency() =>
      Future<void>.delayed(const Duration(milliseconds: 900));

  static User user({String? email}) => User(
    id: 'user_1',
    name: DemoData.name,
    email: email ?? DemoData.email,
    avatarUrl: '',
    joinedAt: DateTime(2025, 3, 14),
  );

  static User login(String email) {
    if (email.trim().toLowerCase() == DemoData.failingEmail) {
      throw DataFailure(401, 'Incorrect email or password');
    }
    return user(email: email.trim());
  }
}
