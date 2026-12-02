import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_assets.dart' show AppAssets;
import '../../../../core/constants/app_constants.dart' show AppConstants;
import '../../../../core/constants/demo_data.dart' show DemoData;
import '../../../../core/design/app_colors.dart' show AppColors;
import '../../../../core/design/app_spacing.dart' show AppSpacing;
import '../../../../core/design/extension.dart'
    show KeyboardExtension, SpacingExtension, TextStyleExtension, TypoExtension;
import '../../../../core/helpers/app_helpers.dart' show AppHelpers;
import '../../../../core/helpers/validators.dart' show Validators;
import '../../../../core/widgets/alert_dialog.dart' show alertDialog;
import '../../../../core/widgets/buttons.dart'
    show CustomRoundedButton, CustomTextButton;
import '../../../../core/widgets/custom_textfield.dart' show CustomTextfield;
import '../../../../core/widgets/fade_slide_in.dart' show FadeSlideIn;
import '../../../../core/widgets/svg_icon.dart' show SvgIcon;
import '../../../articles/presentation/screens/articles_screen.dart'
    show ArticlesScreen;
import '../../providers/auth_provider.dart' show currentUserProvider;

class LoginScreen extends HookConsumerWidget {
  static const routeName = '/login';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = useTextEditingController(
      text: AppConstants.useMockData ? DemoData.email : null,
    );
    final password = useTextEditingController(
      text: AppConstants.useMockData ? DemoData.password : null,
    );
    final emailError = useState<String?>(null);
    final passwordError = useState<String?>(null);
    final loading = useState(false);

    Future<void> submit() async {
      emailError.value = Validators.email(email.text);
      passwordError.value = Validators.loginPassword(password.text);
      if (emailError.value != null || passwordError.value != null) return;

      FocusManager.instance.primaryFocus?.unfocus();
      loading.value = true;
      try {
        final user = await ref
            .read(currentUserProvider.notifier)
            .login(email: email.text, password: password.text);
        if (!context.mounted) return;
        alertDialog(message: 'Welcome back, ${user.firstName}', isError: false);
        AppHelpers.goNamedReplacement(
          routeName: ArticlesScreen.routeName,
          context: context,
        );
      } catch (error) {
        AppHelpers.handleError(error);
        if (context.mounted) loading.value = false;
      }
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(AppSpacing.screen),
          children: [
            AppSpacing.space10.hSpacing,
            FadeSlideIn(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SvgIcon(icon: AppAssets.logo, width: 48, height: 48),
                  AppSpacing.space6.hSpacing,
                  Text('Welcome back', style: context.title1),
                  AppSpacing.space2.hSpacing,
                  Text(
                    'Sign in to read and publish articles.',
                    style: context.callout.muted,
                  ),
                ],
              ),
            ),
            AppSpacing.space8.hSpacing,
            FadeSlideIn(
              index: 1,
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextfield(
                      title: 'Email',
                      controller: email,
                      hintText: 'you@example.com',
                      prefixIcon: CupertinoIcons.mail,
                      textInputType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.email],
                      autocorrect: false,
                      errorText: emailError.value,
                      onChanged: (_) => emailError.value = null,
                    ),
                    AppSpacing.space4.hSpacing,
                    CustomTextfield(
                      title: 'Password',
                      controller: password,
                      hintText: 'Enter your password',
                      prefixIcon: CupertinoIcons.lock,
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      errorText: passwordError.value,
                      onChanged: (_) => passwordError.value = null,
                      onSubmitted: (_) => submit(),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomTextButton(
                        text: 'Forgot password?',
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        onPressed: () => alertDialog(
                          message: 'Wire this to your reset flow',
                          isError: false,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AppSpacing.space2.hSpacing,
            FadeSlideIn(
              index: 2,
              child: CustomRoundedButton(
                text: 'Sign in',
                isLoading: loading.value,
                onPressed: submit,
              ),
            ),
            if (AppConstants.useMockData) ...[
              AppSpacing.space6.hSpacing,
              Text(
                'Mock mode: any valid email signs in. '
                'Use ${DemoData.failingEmail} to see a failed login.',
                textAlign: TextAlign.center,
                style: context.footnote.withColor(AppColors.subtleForeground),
              ),
            ],
            20.hSpacing,
          ],
        ),
      ),
    ).dismissKeyboardOnTap;
  }
}
