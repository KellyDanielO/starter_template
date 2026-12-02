import 'package:flutter/cupertino.dart';

import '../data_state/data_state.dart' show DataFailure, NetworkFailure;
import '../design/app_colors.dart' show AppColors;
import '../design/app_spacing.dart' show AppSpacing;
import '../design/app_typo.dart' show AppTypo;
import 'buttons.dart' show CustomOutlinedRoundedButton;
import 'icon_tile.dart' show IconTile;
import 'pressable.dart' show AppPressable;

enum ErrorKind {
  network(
    CupertinoIcons.wifi_slash,
    "You're offline",
    'Check your internet connection and try again.',
  ),
  server(
    CupertinoIcons.exclamationmark_triangle,
    'Something went wrong on our end',
    'Please try again in a moment.',
  ),
  unauthorized(
    CupertinoIcons.lock,
    'Session expired',
    'Please log in again to continue.',
  ),
  notFound(
    CupertinoIcons.search,
    'Not found',
    "We couldn't find what you were looking for.",
  ),
  generic(
    CupertinoIcons.exclamationmark_circle,
    'Something went wrong',
    'Please try again.',
  );

  final IconData icon;
  final String title;
  final String message;

  const ErrorKind(this.icon, this.title, this.message);

  bool get isRetryable => this != unauthorized;

  factory ErrorKind.of(Object error) {
    if (error is NetworkFailure) return network;
    if (error is! DataFailure) return generic;
    return switch (error.status) {
      401 || 403 => unauthorized,
      404 => notFound,
      >= 500 => server,
      _ => generic,
    };
  }
}

class ErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const ErrorView({super.key, required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final kind = ErrorKind.of(error);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTile(
              icon: kind.icon,
              size: 56,
              background: AppColors.muted,
              foreground: AppColors.mutedForeground,
            ),
            const SizedBox(height: AppSpacing.space4),
            Text(
              kind.title,
              style: AppTypo.headline,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.space1),
            Text(
              kind.message,
              style: AppTypo.callout.copyWith(color: AppColors.mutedForeground),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null && kind.isRetryable) ...[
              const SizedBox(height: AppSpacing.space5),
              CustomOutlinedRoundedButton(
                text: 'Try again',
                width: 160,
                height: 44,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class CompactErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const CompactErrorView({super.key, required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final kind = ErrorKind.of(error);
    final canRetry = onRetry != null && kind.isRetryable;
    return AppPressable(
      onTap: canRetry ? onRetry : null,
      pressedScale: 0.98,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.space4),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          spacing: AppSpacing.space3,
          children: [
            Icon(kind.icon, size: 20, color: AppColors.mutedForeground),
            Expanded(
              child: Text(
                kind.title,
                style: AppTypo.subhead.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ),
            if (canRetry)
              Text(
                'Retry',
                style: AppTypo.subhead.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
