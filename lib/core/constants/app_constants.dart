class AppConstants {
  const AppConstants._();

  static const String appName = 'Starter';

  // Pass with --dart-define=API_BASE_URL=https://api.example.com
  static const String baseUrl = String.fromEnvironment('API_BASE_URL');

  // Services serve mock data until an API base URL is configured.
  static bool get useMockData => baseUrl.isEmpty;

  // Secure storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String onboardingSeenKey = 'onboarding_seen';

  // Auth
  static const String loginUrl = '/auth/login';
  static const String registerUrl = '/auth/register';
  static const String refreshTokenUrl = '/auth/refresh';
  static const String logoutUrl = '/auth/logout';
  static const String meUrl = '/user';

  // Articles
  static const String articlesUrl = '/articles';
  static const String articleUrl = '/articles/{articleId}';
  static const String myArticlesUrl = '/user/articles';
}
