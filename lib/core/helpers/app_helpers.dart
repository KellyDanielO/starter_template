import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart' show AppConstants;
import '../data_state/data_state.dart';
import '../widgets/alert_dialog.dart' show alertDialog;

class AppHelpers {
  static void changeMobileNavColor({
    required Color color,
    Brightness? brightness,
    Color? statusBarColor,
    Brightness? statusBarBrightness,
  }) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        systemNavigationBarColor: color,
        systemNavigationBarIconBrightness: brightness ?? Brightness.light,
        statusBarColor: statusBarColor,
        statusBarBrightness: statusBarBrightness,
      ),
    );
  }

  static GoRoute createCustomTransitionRouteExtra<T>({
    required String path, // Add path parameter
    required Widget Function(T? extra, Map<String, String> params)
    screenBuilder,
  }) {
    return GoRoute(
      path: path, // Use the path parameter here
      pageBuilder: (context, state) {
        final extra = state.extra as T?;
        return CupertinoPage(
          key: state.pageKey,
          child: screenBuilder(extra, state.pathParameters),
        );
      },
    );
  }

  static String getRandomImage() {
    final random = Random();
    int id = random.nextInt(1000); // 0–1000 inclusive
    return "https://picsum.photos/id/$id/200/300";
  }

  static Future<void> openLink(String link) async {
    final uri = Uri.parse(link);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
    } else {
      throw "Could not launch $link";
    }
  }

  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  final _secureStorage = const FlutterSecureStorage();
  AndroidOptions _getAndroidOptions() =>
      const AndroidOptions(encryptedSharedPreferences: true);

  Future<void> writeData(String key, String value) async {
    await _secureStorage.write(
      key: key,
      value: value,
      aOptions: _getAndroidOptions(),
    );
  }

  Future<void> deleteData(String key) async {
    await _secureStorage.delete(key: key, aOptions: _getAndroidOptions());
  }

  Future<void> deleteAll() async {
    await _secureStorage.deleteAll(aOptions: _getAndroidOptions());
  }

  Future<String?> getData(String key) async {
    var data = await _secureStorage.read(
      key: key,
      aOptions: _getAndroidOptions(),
    );
    return data;
  }

  Future<String?> getToken() async {
    var data = await getData('access_token');
    return data;
  }

  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await Future.wait([
      writeData('access_token', accessToken),
      writeData('refresh_token', refreshToken),
    ]);
  }

  Dio dioConfig() {
    var logger = Logger();
    Dio dio = Dio(
      BaseOptions(
        receiveTimeout: const Duration(minutes: 1),
        connectTimeout: const Duration(minutes: 1),
        baseUrl: AppConstants.baseUrl,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          if (kDebugMode) {
            logger.i((request.uri));
            // Sanitize sensitive data before logging
            final sanitizedData = _sanitizeRequestData(request.data);
            logger.i(sanitizedData);
          }
          return handler.next(request);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            // Sanitize sensitive data before logging
            final sanitizedData = _sanitizeResponseData(response.data);
            logger.i(sanitizedData);
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          // save request url
          // final uri = e.requestOptions.uri;
          if (e.response?.statusCode == 419) {
            // Attempt refresh
            final success = await _refreshToken();
            if (kDebugMode) {
              logger.i('Token refresh ${success ? "succeeded" : "failed"}');
            }
            if (success) {
              final retryOptions = e.requestOptions;
              final newAccessToken = await getToken();
              retryOptions.headers['Authorization'] = 'Bearer $newAccessToken';
              try {
                final cloneReq = await dio.fetch(retryOptions);
                return handler.resolve(cloneReq);
              } catch (e) {
                return handler.reject(e as DioException);
              }
            }
          }

          return handler.next(e);
        },
      ),
    );
    return dio;
  }

  // Helper method to sanitize request data before logging
  static dynamic _sanitizeRequestData(dynamic data) {
    if (data == null) return null;
    if (data is Map) {
      final sanitized = Map<String, dynamic>.from(data);
      // Redact sensitive fields
      const sensitiveFields = [
        'password',
        'pin',
        'token',
        'refreshToken',
        'accessToken',
        'bvn',
        'otp',
      ];
      sanitized.forEach((key, value) {
        if (sensitiveFields.any(
          (field) => key.toLowerCase().contains(field.toLowerCase()),
        )) {
          if (kDebugMode) {
            print(value);
          }
          sanitized[key] = '***REDACTED***';
        }
      });
      return sanitized;
    }
    return data;
  }

  // Helper method to sanitize response data before logging
  static dynamic _sanitizeResponseData(dynamic data) {
    if (data == null) return null;
    if (data is Map) {
      final sanitized = Map<String, dynamic>.from(data);
      // Redact sensitive fields
      const sensitiveFields = [
        'password',
        'pin',
        'token',
        'refreshToken',
        'accessToken',
        'bvn',
        'otp',
      ];
      sanitized.forEach((key, value) {
        if (sensitiveFields.any(
          (field) => key.toLowerCase().contains(field.toLowerCase()),
        )) {
          sanitized[key] = '***REDACTED***';
        }
      });
      return sanitized;
    }
    return data;
  }

  Future<bool> _refreshToken() async {
    final logger = Logger();
    if (kDebugMode) {
      logger.i('Refreshing token');
    }
    try {
      final refreshToken = await getData('refresh_token');
      if (kDebugMode) {
        logger.i('Refresh token retrieved (not logged for security)');
      }

      final response = await Dio().post(
        '${AppConstants.baseUrl}/auth/refresh',
        data: {'refreshToken': refreshToken},
        options: Options(
          validateStatus: (status) {
            // Allow all status codes, so Dio doesn’t throw
            return status != null && status < 500;
          },
        ),
      );

      if (kDebugMode) {
        final sanitized = _sanitizeResponseData(response.data);
        logger.i(sanitized);
      }

      if (response.statusCode == 200) {
        final newAccessToken = response.data['accessToken'];
        final newRefreshToken = response.data['refreshToken'];
        await saveTokens(newAccessToken, newRefreshToken);
        return true;
      } else {
        await deleteAll();
        // AppRouter.router.go(SplashScreen.routeName); // TODO: Replace with actual splash screen route
        return false;
      }
    } catch (e) {
      await deleteAll();
      // AppRouter.router.go(SplashScreen.routeName); // TODO: Replace with actual splash screen route
      logger.e("Error refreshing token: $e");
      return false;
    }
  }

  static void goNamed({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) {
    context.push(routeName, extra: extra);
  }

  static void goNamedReplacement({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) {
    context.go(routeName, extra: extra);
  }

  static void goReplace({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) {
    context.replace(routeName, extra: extra);
  }

  static Future<void> openUrl(String url) async {
    final Uri url0 = Uri.parse(url);
    final _ = await launchUrl(url0, mode: LaunchMode.inAppWebView);
  }

  Future<bool> isLoggedIn() async {
    String? accessToken = await getData('access_token');
    if (accessToken == null || accessToken == 'null') {
      return false;
    } else {
      return true;
    }
  }

  static String handleError(dynamic error) {
    String responseMessage = 'Something went wrong';
    if (error is DataState) {
      if (error is NetworkFailure) {
        alertDialog(message: 'Bad internet connection');
        responseMessage = 'Bad internet connection';
      } else if (error is DataFailure) {
        alertDialog(
          message: error.status >= 500 ? 'Something went wrong' : error.message,
        );
        responseMessage = error.status >= 500
            ? 'Something went wrong'
            : error.message;
      } else {
        alertDialog(message: 'Something went wrong');
      }
    } else {
      alertDialog(message: 'Something went wrong');
    }
    return responseMessage;
  }

  static String formatDate(DateTime data) {
    final now = DateTime.now();
    final date = data.toLocal();

    // Check if the date is today
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      // Show only time if today
      return DateFormat("h:mm a").format(date);
    }

    // Check if the date is from this year
    if (date.year == now.year) {
      // Show day and month if it's from this year but not today
      return DateFormat("d, MMMM, h:mm a").format(date);
    }

    // If it's from a previous year, show day, month, year, and time
    return DateFormat("d, MMMM yyyy, h:mm a").format(date);
  }

  static String formatDateMain(DateTime data) {
    final date = data.toLocal();

    // If it's from a previous year, show day, month, year, and time
    return DateFormat("d, MMMM yyyy, h:mm a").format(date);
  }
}
