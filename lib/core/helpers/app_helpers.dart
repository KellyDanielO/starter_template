import 'dart:async' show StreamController;
import 'dart:convert' show base64Url, jsonDecode, utf8;
import 'dart:math' show Random;

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart' show AppConstants;
import '../data_state/data_state.dart';
import '../design/app_motion.dart' show AppMotion;
import '../models/paginated_response.dart' show PaginatedResponse;
import '../widgets/alert_dialog.dart' show alertDialog;
import '../widgets/app_sheets.dart' show showOptionSheet;

/// [overlay] fades in without hiding the screen below, for full-screen
/// viewers that are dismissed by dragging.
enum AppTransition { cupertino, fade, fadeSlide, overlay, none }

/// [unavailable] means the server couldn't answer, so the session is kept.
enum RefreshOutcome { refreshed, unavailable, ended }

const Duration _kRefreshTimeout = Duration(seconds: 20);
const Duration _kRefreshAhead = Duration(minutes: 1);

class AppHelpers {
  static final Logger _logger = Logger();

  static GoRoute createCustomTransitionRouteExtra<T>({
    required String path,
    required Widget Function(T? extra, Map<String, String> params)
    screenBuilder,
    AppTransition transition = AppTransition.cupertino,
  }) {
    return GoRoute(
      path: path,
      pageBuilder: (context, state) {
        final extra = state.extra is T ? state.extra as T : null;
        final child = screenBuilder(extra, state.pathParameters);
        // A pushed screen on iOS must be a CupertinoPage, or swipe-back stops
        // working.
        final effective =
            defaultTargetPlatform == TargetPlatform.iOS &&
                transition == AppTransition.fadeSlide
            ? AppTransition.cupertino
            : transition;
        return switch (effective) {
          AppTransition.cupertino => CupertinoPage(
            key: state.pageKey,
            child: child,
          ),
          AppTransition.fade => fadePage(key: state.pageKey, child: child),
          AppTransition.overlay => fadePage(
            key: state.pageKey,
            child: child,
            opaque: false,
          ),
          AppTransition.fadeSlide => _fadeSlidePage(
            key: state.pageKey,
            child: child,
          ),
          AppTransition.none => NoTransitionPage(
            key: state.pageKey,
            child: child,
          ),
        };
      },
    );
  }

  static Page<void> fadePage({
    required LocalKey key,
    required Widget child,
    bool opaque = true,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      opaque: opaque,
      transitionDuration: AppMotion.page,
      reverseTransitionDuration: AppMotion.normal,
      transitionsBuilder: (context, animation, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: AppMotion.standard),
        child: child,
      ),
    );
  }

  static Page<void> _fadeSlidePage({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionDuration: AppMotion.slow,
      reverseTransitionDuration: AppMotion.normal,
      transitionsBuilder: (context, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.standard,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.06),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  /// Pushes [routeName] on top of the current screen.
  static Future<T?> goNamed<T extends Object?>({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) => context.push<T>(routeName, extra: extra);

  /// Replaces the whole stack with [routeName].
  static void goNamedReplacement({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) {
    context.go(routeName, extra: extra);
  }

  /// Replaces only the current screen with [routeName].
  static void goReplace({
    required String routeName,
    required BuildContext context,
    Object? extra,
  }) {
    context.replace(routeName, extra: extra);
  }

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

  static Future<void> openLink(String link) async {
    final uri = Uri.parse(link);
    if (!await canLaunchUrl(uri)) throw 'Could not launch $link';
    await launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }

  static Future<bool> openExternal(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  static Future<void> openExternalOrAlert(String url) async {
    final opened = await openExternal(url).catchError((_) => false);
    if (!opened) alertDialog(message: 'Could not open the link');
  }

  static Future<void> copyToClipboard(String text) =>
      Clipboard.setData(ClipboardData(text: text));

  static Future<XFile?> pickImage({
    required BuildContext context,
    required String title,
    bool preferFrontCamera = false,
    bool cameraOnly = false,
  }) async {
    const camera = 'Take a photo';
    const library = 'Choose from library';
    final choice = cameraOnly
        ? camera
        : await showOptionSheet(
            context: context,
            title: title,
            options: const [camera, library],
          );
    if (choice == null) return null;

    try {
      return await ImagePicker().pickImage(
        source: choice == camera ? ImageSource.camera : ImageSource.gallery,
        preferredCameraDevice: preferFrontCamera
            ? CameraDevice.front
            : CameraDevice.rear,
        maxWidth: 2000,
        imageQuality: 85,
      );
    } on PlatformException catch (e) {
      alertDialog(
        message:
            e.code == 'camera_access_denied' || e.code == 'photo_access_denied'
            ? 'Allow access in Settings to add a photo'
            : 'Could not open the ${choice == camera ? 'camera' : 'photo library'}',
      );
      return null;
    }
  }

  /// A placeholder photo for mock data and skeletons.
  static String getRandomImage({int width = 600, int height = 400}) {
    final id = Random().nextInt(1000);
    return 'https://picsum.photos/id/$id/$width/$height';
  }

  /// Wraps every API call so callers only ever see [DataState] failures.
  static Future<T> handleApiRequest<T>(Future<T> Function() apiCall) async {
    try {
      return await apiCall();
    } on DataState {
      rethrow;
    } on DioException catch (e) {
      if (kDebugMode) _logger.w(e.message, error: e.response?.data);

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw NetworkFailure(0, 'Bad internet connection');
      }

      final statusCode = e.response?.statusCode ?? 500;
      final body = e.response?.data;
      final message = body is Map && body['message'] is String
          ? body['message'] as String
          : 'Something went wrong';

      if (statusCode == 429) {
        final data = body is Map ? body['data'] : null;
        final retryAfter = data is Map ? data['retry_after_seconds'] : null;
        throw CooldownFailure(
          statusCode,
          message,
          retryAfter is num ? retryAfter.toInt() : 60,
        );
      }
      throw DataFailure(statusCode, message);
    } catch (e, stack) {
      _logger.e('handleApiRequest', error: e, stackTrace: stack);
      throw DataFailure(500, 'Something went wrong');
    }
  }

  /// Reads every page of a list, one request at a time.
  static Future<List<T>> fetchAllPages<T>(
    Future<PaginatedResponse<T>> Function(int page) fetch,
  ) async {
    final all = <T>[];
    var page = 1;
    while (true) {
      final result = await handleApiRequest(() => fetch(page));
      all.addAll(result.data);
      if (page >= result.meta.totalPages) return all;
      page++;
    }
  }

  /// Shows the right toast for [error] and returns the message shown.
  static String handleError(Object? error) {
    _logger.e('handleError', error: error);
    final message = switch (error) {
      NetworkFailure() => 'Bad internet connection',
      CooldownFailure(:final retryAfterSeconds) =>
        'Too many attempts. Try again in ${retryAfterSeconds}s',
      DataFailure(:final status, :final message) =>
        status >= 500 ? 'Something went wrong' : message,
      _ => 'Something went wrong',
    };
    alertDialog(message: message);
    return message;
  }

  final _secureStorage = const FlutterSecureStorage();
  AndroidOptions _getAndroidOptions() =>
      const AndroidOptions(encryptedSharedPreferences: true);

  Future<void> writeData(String key, String value) => _secureStorage.write(
    key: key,
    value: value,
    aOptions: _getAndroidOptions(),
  );

  Future<String?> getData(String key) =>
      _secureStorage.read(key: key, aOptions: _getAndroidOptions());

  Future<void> deleteData(String key) =>
      _secureStorage.delete(key: key, aOptions: _getAndroidOptions());

  Future<void> deleteAll() =>
      _secureStorage.deleteAll(aOptions: _getAndroidOptions());

  Future<String?> getToken() => getData(AppConstants.accessTokenKey);

  Future<String> bearerToken() async => 'Bearer ${await getToken()}';

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token != 'null';
  }

  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await Future.wait([
      writeData(AppConstants.accessTokenKey, accessToken),
      writeData(AppConstants.refreshTokenKey, refreshToken),
    ]);
    _tokenSaves.add(null);
  }

  Future<void> clearTokens() => Future.wait([
    deleteData(AppConstants.accessTokenKey),
    deleteData(AppConstants.refreshTokenKey),
  ]);

  static final _tokenSaves = StreamController<void>.broadcast();

  /// Fires after new tokens are stored, like after a refresh.
  static Stream<void> get tokenSaves => _tokenSaves.stream;

  /// Set by the current-user provider so a dead session signs the user out.
  static void Function()? onSessionExpired;

  /// The access token, refreshed first when it expires within [margin].
  Future<String?> freshToken({
    Duration margin = const Duration(minutes: 2),
  }) async {
    final token = await getToken();
    final expiry = token == null ? null : tokenExpiry(token);
    if (expiry == null || expiry.difference(DateTime.now()) >= margin) {
      return token;
    }
    return await refreshSession() == RefreshOutcome.refreshed
        ? getToken()
        : token;
  }

  /// When a JWT stops being accepted, or null when it has no readable expiry.
  static DateTime? tokenExpiry(String token) {
    final parts = token.split('.');
    if (parts.length != 3) return null;
    try {
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      final exp = payload is Map ? payload['exp'] : null;
      return exp is num
          ? DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000)
          : null;
    } catch (_) {
      return null;
    }
  }

  static Future<RefreshOutcome>? _refreshing;

  /// Shared by every caller, so concurrent refreshes spend the refresh token once.
  Future<RefreshOutcome> refreshSession() =>
      _refreshing ??= _refreshToken().whenComplete(() => _refreshing = null);

  Future<void> _endSession() async {
    await deleteAll();
    onSessionExpired?.call();
  }

  // Only the server rejecting the refresh token ends the session. Rate limits,
  // outages and dropped connections keep it, so a bad minute never logs out.
  Future<RefreshOutcome> _refreshToken() async {
    final refreshToken = await getData(AppConstants.refreshTokenKey);
    if (refreshToken == null) {
      await _endSession();
      return RefreshOutcome.ended;
    }

    try {
      final response =
          await Dio(
            BaseOptions(
              connectTimeout: _kRefreshTimeout,
              receiveTimeout: _kRefreshTimeout,
            ),
          ).post(
            '${AppConstants.baseUrl}${AppConstants.refreshTokenUrl}',
            data: {'refresh_token': refreshToken},
            options: Options(validateStatus: (status) => status != null),
          );

      final status = response.statusCode;
      if (status == 200) {
        final tokens = response.data['data'];
        await saveTokens(tokens['access_token'], tokens['refresh_token']);
        return RefreshOutcome.refreshed;
      }
      if (status == 401 || status == 403) {
        if (await getData(AppConstants.refreshTokenKey) != refreshToken) {
          return RefreshOutcome.refreshed;
        }
        await _endSession();
        return RefreshOutcome.ended;
      }
      _logger.w('Token refresh answered $status; keeping the session');
      return RefreshOutcome.unavailable;
    } catch (e) {
      _logger.e('Error refreshing token', error: e);
      return RefreshOutcome.unavailable;
    }
  }

  Dio dioConfig() {
    final dio = Dio(
      BaseOptions(
        receiveTimeout: const Duration(minutes: 1),
        connectTimeout: const Duration(minutes: 1),
        baseUrl: AppConstants.baseUrl,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          if (request.headers.containsKey('Authorization')) {
            final token = await freshToken(margin: _kRefreshAhead);
            if (token != null) {
              request.headers['Authorization'] = 'Bearer $token';
            }
          }
          if (kDebugMode) {
            _logger.i('${request.method} ${request.uri}');
            if (request.data != null) _logger.i(_redact(request.data));
          }
          return handler.next(request);
        },
        onResponse: (response, handler) {
          if (kDebugMode) _logger.i(_redact(response.data));
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          final request = e.requestOptions;
          final expired =
              e.response?.statusCode == 401 &&
              request.headers.containsKey('Authorization') &&
              request.extra['retried'] != true;
          if (!expired) return handler.next(e);

          // Another request may have refreshed while this one was in flight.
          final current = await getToken();
          final outcome =
              current != null &&
                  request.headers['Authorization'] != 'Bearer $current'
              ? RefreshOutcome.refreshed
              : await refreshSession();
          switch (outcome) {
            case RefreshOutcome.refreshed:
              request.extra['retried'] = true;
              request.headers['Authorization'] = 'Bearer ${await getToken()}';
              try {
                return handler.resolve(await dio.fetch(request));
              } on DioException catch (retryError) {
                return handler.reject(retryError);
              }
            case RefreshOutcome.unavailable:
              return handler.reject(
                DioException(
                  requestOptions: request,
                  type: DioExceptionType.connectionError,
                  error: e.error,
                ),
              );
            case RefreshOutcome.ended:
              return handler.next(e);
          }
        },
      ),
    );
    return dio;
  }

  static const _sensitiveFields = ['password', 'pin', 'token', 'bvn', 'otp'];

  static dynamic _redact(dynamic data) {
    if (data is Map) {
      return {
        for (final entry in data.entries)
          entry.key:
              _sensitiveFields.any(
                (field) => entry.key.toString().toLowerCase().contains(field),
              )
              ? '***REDACTED***'
              : _redact(entry.value),
      };
    }
    if (data is List) return data.map(_redact).toList();
    return data;
  }
}
