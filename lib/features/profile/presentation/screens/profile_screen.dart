import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_constants.dart' show AppConstants;
import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/design/extension.dart'
    show SpacingExtension, TextStyleExtension, TypoExtension;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/helpers/formatters.dart' show AppFormat;
import '../../../../core/widgets/app_card.dart' show AppCard;
import '../../../../core/widgets/app_skeleton.dart' show AppSkeleton;
import '../../../../core/widgets/confirmation_popup.dart'
    show showConfirmationPopup;
import '../../../../core/widgets/error_view.dart' show ErrorView;
import '../../../../core/widgets/menu_tile.dart' show MenuTile;
import '../../../../core/widgets/screen_header.dart' show ScreenHeader;
import '../../../../core/widgets/status_pill.dart' show PillTone, StatusPill;
import '../../../articles/providers/articles_provider.dart'
    show myArticlesProvider;
import '../../../articles/presentation/screens/create_article_screen.dart'
    show showCreateArticle;
import '../../../auth/providers/auth_provider.dart' show currentUserProvider;
import '../../../auth/models/user.dart' show User;
import '../widgets/profile_avatar.dart' show ProfileAvatar;

final User _skeletonUser = User(
  id: 'skeleton',
  name: 'Placeholder Name',
  email: 'placeholder@example.com',
  avatarUrl: '',
  joinedAt: DateTime(2026),
);

class ProfileScreen extends HookConsumerWidget {
  static const routeName = '/profile';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articleCount = ref.watch(myArticlesProvider).value?.length;
    final loggingOut = useState(false);

    Future<void> logout() async {
      final confirmed = await showConfirmationPopup(
        context: context,
        icon: CupertinoIcons.square_arrow_right,
        title: 'Log out?',
        message: 'You will need to sign in again to read articles.',
        confirmLabel: 'Log out',
        destructive: true,
      );
      if (!confirmed) return;
      loggingOut.value = true;
      try {
        await ref.read(currentUserProvider.notifier).logout();
      } catch (error) {
        AppHelpers.handleError(error);
        if (context.mounted) loggingOut.value = false;
      }
    }

    Widget header(User user) => AppCard(
      child: Row(
        spacing: AppSpacing.space4,
        children: [
          ProfileAvatar(initials: user.initials, imageUrl: user.avatarUrl),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(user.name, style: context.title3),
                Text(user.email, style: context.callout.muted),
                4.hSpacing,
                StatusPill(
                  label: 'Joined ${AppFormat.monthYear(user.joinedAt)}',
                  tone: PillTone.success,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const ScreenHeader(title: 'Profile'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  AppSpacing.space2,
                  AppSpacing.screen,
                  AppSpacing.space6,
                ),
                children: [
                  ref
                      .watch(currentUserProvider)
                      .when(
                        data: (user) => user == null
                            ? const SizedBox.shrink()
                            : header(user),
                        loading: () =>
                            AppSkeleton(child: header(_skeletonUser)),
                        error: (error, _) => ErrorView(
                          error: error,
                          onRetry: () => ref.invalidate(currentUserProvider),
                        ),
                      ),
                  AppSpacing.space4.hSpacing,
                  AppCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space1,
                    ),
                    child: Column(
                      children: [
                        MenuTile(
                          icon: CupertinoIcons.square_pencil,
                          title: 'Write an article',
                          subtitle: articleCount == null
                              ? null
                              : '$articleCount published by you',
                          onTap: () => showCreateArticle(context),
                        ),
                        const Divider(),
                        MenuTile(
                          icon: CupertinoIcons.globe,
                          title: 'Flutter docs',
                          subtitle: 'Open the Flutter documentation',
                          onTap: () => AppHelpers.openExternalOrAlert(
                            'https://docs.flutter.dev/',
                          ),
                        ),
                        const Divider(),
                        MenuTile(
                          icon: CupertinoIcons.square_arrow_right,
                          title: loggingOut.value ? 'Logging out…' : 'Log out',
                          destructive: true,
                          onTap: loggingOut.value ? null : logout,
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.space6.hSpacing,
                  Text(
                    AppConstants.useMockData
                        ? 'Running on mock data'
                        : 'Connected to ${AppConstants.baseUrl}',
                    textAlign: TextAlign.center,
                    style: context.footnote.withColor(
                      AppColors.subtleForeground,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
